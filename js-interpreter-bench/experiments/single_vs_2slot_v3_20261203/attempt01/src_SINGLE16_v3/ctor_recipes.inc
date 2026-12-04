typedef struct NumericRecipe {FourRecipe fields;JSValue zero[3];} NumericRecipe;
static int np_slot(const uint8_t**pp,const uint8_t*end,int put){
 const uint8_t*p=*pp;unsigned i;
 if(p>=end)return -1;
 if(*p>=(put?OP_put_arg0:OP_get_arg0) && *p<=(put?OP_put_arg3:OP_get_arg3)){i=*p-(put?OP_put_arg0:OP_get_arg0);p++;}
 else if(*p==(put?OP_put_arg:OP_get_arg)&&end-p>=3){i=get_u16(p+1);p+=3;}else return -1;
 *pp=p;return i;
}
static const uint8_t*np_jump(const uint8_t*p,const uint8_t*end,int conditional){
 if(p>=end)return NULL;
 if(*p==(conditional?OP_if_false8:OP_goto8)&&end-p>=2)return p+1+(int8_t)p[1];
 if(!conditional&&*p==OP_goto16&&end-p>=3)return p+1+(int16_t)get_u16(p+1);
 if(*p==(conditional?OP_if_false:OP_goto)&&end-p>=5)return p+1+(int32_t)get_u32(p+1);
 return NULL;
}
static int np_zero(JSFunctionBytecode*b,const uint8_t**pp,const uint8_t*end,JSValue*out){
 const uint8_t*p=*pp;JSValue v;
 if(p>=end)return 0;
 if(*p==OP_push_0){v=JS_NewInt32(NULL,0);p++;}
 else if(*p==OP_push_const8&&end-p>=2&&p[1]<b->cpool_count){v=b->cpool[p[1]];p+=2;}
 else if(*p==OP_push_const&&end-p>=5&&get_u32(p+1)<b->cpool_count){v=b->cpool[get_u32(p+1)];p+=5;}
 else return 0;
 if(!JS_IsNumber(v))return 0;
 double n=JS_VALUE_GET_TAG(v)==JS_TAG_INT?JS_VALUE_GET_INT(v):JS_VALUE_GET_FLOAT64(v);
 if(n!=0)return 0;*out=v;*pp=p;return 1;
}
static int np_recipe(JSFunctionBytecode*b,NumericRecipe*r){
 const uint8_t*p=b->byte_code_buf,*end=p+b->byte_code_len;JSValue zeros[3];
 if(b->func_kind!=JS_FUNC_NORMAL||b->arg_count!=3||b->var_count!=1||b->var_ref_count||b->closure_var_count||b->need_home_object||b->is_derived_class_constructor||!b->has_simple_parameter_list||end-p<3||p[0]!=OP_push_this||p[1]!=OP_put_loc0)return 0;
 p+=2;int normalized=*p!=OP_get_loc0;
 if(normalized){
  unsigned seen=0;
  for(unsigned i=0;i<3;i++){
   int a=np_slot(&p,end,0);if(a<0||a>=3||(seen&(1u<<a))||p>=end||*p++!=OP_lnot)return 0;
   const uint8_t*t=np_jump(p,end,1);if(!t)return 0;p+=(*p==OP_if_false8||*p==OP_goto8)?2:*p==OP_goto16?3:5;
   if(!np_zero(b,&p,end,&zeros[a])||np_slot(&p,end,1)!=a||p!=t)return 0;seen|=1u<<a;
  }
 }
 r->fields.n=3;
 for(unsigned i=0;i<3;i++){
  if(p>=end||*p++!=OP_get_loc0)return 0;
  int a=np_slot(&p,end,0);if(a<0||a>=3)return 0;r->fields.arg[i]=a;
  if(normalized)r->zero[i]=zeros[a];
  else{
   const uint8_t*f=np_jump(p,end,1);if(!f)return 0;p+=(*p==OP_if_false8||*p==OP_goto8)?2:*p==OP_goto16?3:5;
   if(np_slot(&p,end,0)!=a)return 0;
   const uint8_t*t=np_jump(p,end,0);if(!t)return 0;p+=(*p==OP_if_false8||*p==OP_goto8)?2:*p==OP_goto16?3:5;
   if(p!=f||!np_zero(b,&p,end,&r->zero[i])||p!=t)return 0;
  }
  if(end-p<5||*p!=OP_put_field)return 0;r->fields.atom[i]=get_u32(p+1);p+=5;
  for(unsigned j=0;j<i;j++)if(r->fields.atom[i]==r->fields.atom[j])return 0;
 }
 return p+1==end&&*p==OP_return_undef;
}
static int np_wrapper(JSFunctionBytecode*b,JSAtom*init,JSAtom*apply){
 const uint8_t*p=b->byte_code_buf;
 if(b->func_kind!=JS_FUNC_NORMAL||b->arg_count||b->var_count!=2||b->var_ref_count||b->closure_var_count||b->need_home_object||b->is_derived_class_constructor||!b->has_simple_parameter_list||b->byte_code_len!=22)return 0;
 int special=p[2]==OP_special_object;
#ifdef NP_OLD_FORWARD
 special|=p[2]==OP_forward_ctor;
#endif
 if(p[0]!=OP_push_this||p[1]!=OP_put_loc0||!special||p[3]!=1 /* OP_SPECIAL_OBJECT_ARGUMENTS, declared later */||p[4]!=OP_put_loc1||(p[5]!=OP_get_loc0&&p[5]!=OP_v6_get_loc0)||(p[6]!=OP_get_field&&p[6]!=OP_get_field_rdi)||(p[11]!=OP_get_field2&&p[11]!=OP_get_field2_rdi)||p[16]!=OP_get_loc0||p[17]!=OP_get_loc1||p[18]!=OP_call_method||get_u16(p+19)!=2||p[21]!=OP_return_undef)return 0;
 *init=p[6]==OP_get_field?get_u32(p+7):((ReadICSite*)(p+7+get_u32(p+7)))->atom;
 *apply=p[11]==OP_get_field2?get_u32(p+12):((ReadICSite*)(p+12+get_u32(p+12)))->atom;
 return 1;
}
static int np_data(JSObject*o,JSAtom atom,JSValue*out){
 for(unsigned depth=0;o&&depth<32;depth++,o=o->shape->proto){
  if(o->is_exotic)return 0;JSProperty*p;JSShapeProperty*d=find_own_property(&p,o,atom);
  if(d){if(d->flags&JS_PROP_TMASK)return 0;*out=p->u.value;return 1;}
 }return 0;
}

/* Parent plans preserve two physical objects. The child binding is resolved
 * currently through ordinary data slots, never a saved constructor result. */
typedef struct NestedRecipe {FourRecipe fields;uint16_t var;uint8_t kind,path_n;JSAtom path[4];JSValue constants[3];FourSite*child;} NestedRecipe;
static int nest_recipe(JSFunctionBytecode*b,NestedRecipe*r){
 memset(r,0,sizeof(*r));
 if(b->arg_count==2&&plan_recipe(b,&r->fields)&&r->fields.n==2){r->kind=2;return 1;}
 const uint8_t*p=b->byte_code_buf,*end=p+b->byte_code_len;
 if(b->arg_count||b->var_count!=1||b->var_ref_count||b->func_kind!=JS_FUNC_NORMAL||b->need_home_object||b->is_derived_class_constructor||!b->has_simple_parameter_list||end-p<10||p[0]!=OP_push_this||p[1]!=OP_put_loc0||p[2]!=OP_get_loc0)return 0;p+=3;
 if(end-p<3||*p!=OP_get_var)return 0;r->var=get_u16(p+1);p+=3;if(r->var>=b->closure_var_count)return 0;
 while(end-p>=5&&(*p==OP_get_field||*p==OP_get_field_rdi)){
  if(r->path_n==4)return 0;r->path[r->path_n++]=*p==OP_get_field?get_u32(p+1):((ReadICSite*)(p+1+get_u32(p+1)))->atom;p+=5;
 }
 if(!r->path_n||p>=end||*p++!=OP_dup)return 0;
 for(unsigned n=0;n<3;n++)if(!np_zero(b,&p,end,&r->constants[n]))return 0;
 if(end-p<3||*p!=OP_four_ctor||get_u16(p+1)>=b->four_count)return 0;
 r->child=&b->four_sites[get_u16(p+1)];if(r->child->argc!=3)return 0;p+=3;
 if(end-p!=6||*p!=OP_put_field||p[5]!=OP_return_undef)return 0;
 r->fields.n=1;r->fields.atom[0]=get_u32(p+1);r->kind=1;return 1;
}
static int nest_binding(JSObject*initializer,const NestedRecipe*r,JSValue*out){
 JSVarRef*v=initializer->u.func.var_refs[r->var];JSValue x=*v->pvalue;if(JS_IsUninitialized(x))return 0;
 for(unsigned n=0;n<r->path_n;n++){if(JS_VALUE_GET_TAG(x)!=JS_TAG_OBJECT||!np_data(JS_VALUE_GET_OBJ(x),r->path[n],&x))return 0;}
 *out=x;return JS_VALUE_GET_TAG(x)==JS_TAG_OBJECT;
}
