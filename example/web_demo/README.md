### Web demo of FMM

To run this demo, you need to first [install the python api](https://fmm-wiki.github.io/docs/installation/) of fmm.

- fmm
- numpy
- flask
- tornado: for Python 2.7, 5.1 version is required.

Install with pip

```bash
pip install --upgrade pip
pip install numpy flask tornado==5.1
```

### Download routable shapefile

Download a routable network shapefile (with id, source, target fields)
from OSM using osmnx following the tutorial [osm map matching](https://github.com/cyang-kth/osm_mapmatching).

An example dataset is provided as [data.tar.gz](data/data.tar.gz).

```
# Extract the dataset
tar -xvf data/data.tar.gz -C data
```

### Run the fmm web demo

```bash
# Precompute UBODT file
ubodt_gen --network ../data/sample/edges.shp --network_id fid --source u --target v \
--delta 0.03 -o ../data/sample/ubodt.txt --use_omp
# Start the web app
python web_demo.py -c fmm_config.json
```

### Run the stmatch web demo

```bash
# Start the web app
python web_demo.py -c stmatch_config.json
```

Visit `http://localhost:5000` in your browser.


### Get Boundary using geopandas

```shell
>>> import geopandas
>>> gdf = geopandas.read_file('../data/daegu/edges.shp', encoding='utf-8')
gdf.head(10)
>>> gdf.head(10)
                    osmid  oneway   highway    length    name bridge lanes   ref maxspeed access service tunnel width junction          u           v  key  fid                                           geometry
0               277944990       0   footway    42.325    None   None  None  None     None   None    None   None  None     None  288219584  7966967340    0    0  LINESTRING (128.59961 35.88857, 128.59971 35.8...
1  [306234100, 277944990]       0   footway   872.263    None   None  None  None     None   None    None   None  None     None  288219584  3114875253    0    1  LINESTRING (128.59961 35.88857, 128.59947 35.8...
2               854302581       0   footway   136.868    None   None  None  None     None   None    None   None  None     None  288219584  7966967333    0    2  LINESTRING (128.59961 35.88857, 128.59936 35.8...
3               854302580       0   footway    43.808    None   None  None  None     None   None    None   None  None     None  288219613  7966967330    0    3  LINESTRING (128.60027 35.88807, 128.59987 35.8...
4               277944990       0   footway   152.955    None   None  None  None     None   None    None   None  None     None  288219613  7966967336    0    4  LINESTRING (128.60027 35.88807, 128.60035 35.8...
5               277944990       0   footway    17.809    None   None  None  None     None   None    None   None  None     None  288219613  7966967333    0    5  LINESTRING (128.60027 35.88807, 128.60014 35.8...
6               277944990       0   footway   366.375    None   None  None  None     None   None    None   None  None     None  288219664  7966967336    0    6  LINESTRING (128.60122 35.88355, 128.60119 35.8...
7               306234103       0  cycleway   366.741  신천자전거길   None  None  None     None   None    None   None  None     None  288219664  7966967337    0    7  LINESTRING (128.60122 35.88355, 128.60118 35.8...
8               306542056       0  cycleway  2809.422  신천자전거길   None  None  None     None   None    None   None  None     None  288219664  3110812556    0    8  LINESTRING (128.60122 35.88355, 128.60127 35.8...
9               854279121       0   footway   401.118    None   None  None  None     None   None    None   None  None     None  288219664  7966815225    0    9  LINESTRING (128.60122 35.88355, 128.60126 35.8...
>>> gdf.geometry.total_bounds
array([128.3551828,  35.6079245, 128.7594642,  36.015694 ])
>>>
```