# QuickJS IC 组合计时

每项每版一个新进程，CPU 2，版本顺序轮换，首次 Run 计入。单位为 ms/Run，负数更快。

独立对齐批次使用 `-falign-functions=64 -falign-jumps=32 -falign-loops=32`。结果与本批对齐的 SPARSE 比较。

| 版本 | Octane GM | SunSpider GM |
|---|---:|---:|
|SPARSE_ALIGN64|47.5011|12.0333|
|ORTHO_3_INIT_ALIGN64|46.8432 (-1.39%)|11.7944 (-1.99%)|

## octane

| 项目 | SPARSE_ALIGN64 | ORTHO_3_INIT_ALIGN64 |
|---|---:|---:|
|Richards|2.2583|2.1331 (-5.54%)|
|DeltaBlue|4.8013|4.4747 (-6.80%)|
|Crypto.Encrypt|3.7469|3.8461 (+2.65%)|
|Crypto.Decrypt|70.6302|71.5185 (+1.26%)|
|RayTrace|27.3068|27.0790 (-0.83%)|
|EarleyBoyer.Earley|4.6088|4.5998 (-0.20%)|
|EarleyBoyer.Boyer|56.4403|55.7702 (-1.19%)|
|RegExp|138.2558|138.4589 (+0.15%)|
|Splay|1.3672|1.3157 (-3.77%)|
|NavierStokes|43.2271|44.4448 (+2.82%)|
|PdfJS|119.9786|123.2281 (+2.71%)|
|Mandreel|1204.0373|1209.3371 (+0.44%)|
|Gameboy|212.8019|203.5170 (-4.36%)|
|CodeLoad.Closure|0.4861|0.4835 (-0.52%)|
|CodeLoad.JQuery|8.7263|8.7017 (-0.28%)|
|Typescript|1447.3274|1463.1684 (+1.09%)|
|zlib|5119.2762|4840.5760 (-5.44%)|
|**GM**|47.5011|46.8432 (-1.39%)|

## sunspider

| 项目 | SPARSE_ALIGN64 | ORTHO_3_INIT_ALIGN64 |
|---|---:|---:|
|3d-cube|14.2125|14.3785 (+1.17%)|
|3d-morph|11.0945|11.2973 (+1.83%)|
|3d-raytrace|11.2991|11.1614 (-1.22%)|
|access-binary-trees|7.6543|3.9938 (-47.82%)|
|access-fannkuch|26.6992|28.1534 (+5.45%)|
|access-nbody|10.9791|11.1263 (+1.34%)|
|access-nsieve|14.4212|14.8240 (+2.79%)|
|bitops-3bit-bits-in-byte|6.8786|6.9475 (+1.00%)|
|bitops-bits-in-byte|17.0828|16.2474 (-4.89%)|
|bitops-bitwise-and|6.8274|6.6283 (-2.92%)|
|bitops-nsieve-bits|10.8153|12.0676 (+11.58%)|
|controlflow-recursive|4.8926|4.9181 (+0.52%)|
|crypto-aes|9.9529|10.0076 (+0.55%)|
|crypto-md5|4.9823|4.9213 (-1.22%)|
|crypto-sha1|4.5619|4.5176 (-0.97%)|
|date-format-tofte|21.5456|21.4030 (-0.66%)|
|date-format-xparb|16.9591|17.0436 (+0.50%)|
|math-cordic|16.6652|16.9665 (+1.81%)|
|math-partial-sums|8.7337|8.1373 (-6.83%)|
|math-spectral-norm|5.9894|5.9804 (-0.15%)|
|regexp-dna|66.9995|66.6611 (-0.51%)|
|string-base64|10.4642|10.5573 (+0.89%)|
|string-fasta|17.7700|18.3253 (+3.12%)|
|string-tagcloud|18.2508|18.3305 (+0.44%)|
|string-unpack-code|33.7008|33.5724 (-0.38%)|
|string-validate-input|9.1051|9.1980 (+1.02%)|
|**GM**|12.0333|11.7944 (-1.99%)|
