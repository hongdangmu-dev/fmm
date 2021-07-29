### Command line examples

:warning: For `fmm`, it takes an ubodt file that can be generated using the `ubodt_gen`.

- Precompute UBODT

  ```bash
  # XML configuration
  ubodt_gen ubodt_config.xml
  # Command line arguments
  ubodt_gen --network ../data/sample/edges.shp --output ../data/sample/ubodt.txt --delta 3
  ```

- Precompute UBODT parallelly

  ```bash
  # XML configuration
  ubodt_gen ubodt_config_omp.xml
  # Command line arguments
  ubodt_gen --network ../data/sample/edges.shp --output ../data/sample/ubodt.txt --delta 3 --use_omp
  ```

- Matching GPS trajectory in shapefile using fmm

  ```bash
  # XML configuration
  fmm fmm_config.xml
  # Command line arguments
  fmm --ubodt ../data/sample/ubodt.txt --network ../data/sample/edges.shp --gps ../data/sample/trips.shp -k 4 -r 0.4 -e 0.5 --output mr.txt
  ```

- Matching GPS trajectory in shapefile using stmatch

  ```bash
  # XML configuration
  # XML configuration
  stmatch stmatch_config.xml
  # Command line arguments
  stmatch --network ../data/sample/edges.shp --gps ../data/sample/trips.shp -k 4 -r 0.4 -e 0.5 --output mr.txt
  ```

- Matching GPS trajectory in CSV file using fmm

  ```bash
  # XML configuration
  fmm fmm_config_csv_trajectory.xml
  # Command line arguments
  fmm --ubodt ../data/sample/ubodt.txt --network ../data/sample/edges.shp --gps ../data/sample/trips.csv -k 4 -r 0.4 -e 0.5 --output mr.txt

  stmatch --network "conv/edges.shp" --network_id fid --source u --target v --gps "./conv/씽씽_대구이동_0301_0331.json.csv" 8 -r 0.004 -e 0.005 --output ./conv/mr.txt --log_level 1
  ```

- Matching GPS Points in CSV file using fmm  

  ```bash
  # XML configuration
  fmm fmm_config_csv_point.xml
  # Command line arguments
  fmm --ubodt ../data/sample/ubodt.txt --network ../data/sample/edges.shp --gps ../data/sample/gps.csv --gps_point -k 4 -r 0.4 -e 0.5 --output mr.txt
  ```

- Parallel map matching

  ```bash
  # XML configuration
  fmm fmm_config_omp.xml
  # Command line arguments
  fmm --ubodt ../data/sample/ubodt.txt --network ../data/sample/edges.shp --gps ../data/sample/gps.csv --gps_point -k 4 -r 0.4 -e 0.5 --output mr.txt --use_omp
  ```

- Customized output fields
  ```bash
  # XML configuration
  fmm fmm_config_output_fields.xml
  # Command line arguments
  fmm --ubodt ../data/sample/ubodt.txt --network ../data/sample/edges.shp --gps ../data/sample/gps.csv --gps_point -k 4 -r 0.4 -e 0.5 --output mr.txt --output_fields opath,cpath,mgeom,tpath,spdist
  ```
