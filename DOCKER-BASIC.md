# Pengenalan Container

Container adalah sebuah aplikasi yang berjalan di atas container manager yang berjalan diatas os bukan os itu sendiri sepertti VM, jadi dia lebih ringan dan juga lebih cepat karena tidak membutuhkan OS sendiri, ukurannya hanya MB berbeda dengan VM yang

Kalau kita pakai container kita bisa mem-package aplikasi dan dependency-nya tanpa harus menggabungkan sistem operasi

Container akan menggunakan sistem operasi Host di mana container berjalan . jadi tidak perlu os lagi, beda dengan VM yang membutuhkan os di dalam os misalkan.

Hypervisor : Virtual Machine Manager
Infrastructur : Pondasi dari sebuah sistem meliputi server, jaringan, sistem operasi (os), hingga penyimpanan data .

Sebelum di temukan Teknologi Container dulu di sebuah infrastruktur biasanya akan install Hypervisor dimana itu berat dan juga tidak terisolasi dan ribet karena kita cuma butuh vm nya bukan os nya juga gitu kan

# Pengenalan Docker

Docker adalah salah satu implementasi dari container manager

# Docker Arhitecture

1. Docker menggunakan arsitektur Client-Server
2. Docker Client berinteraksi dengan Docker Daemon (server) (rest api)

# Docker Install

Windows dan Mac Docker Container akan membuat sebuah virtualisasi untuk linux jadi wajib pakai Docker Desktop

Namun kalau linux tidak perlu Docker Desktop karena container sebenarnya bukan mesin virtual—container hanyalah proses biasa yang diisolasi, dan fitur isolasi itu sudah tertanam di dalam kernel Linux sejak awal.

Kalau di mac dan windows docker destop harus running baru bisa pakai docker namun kita bisa set pengaturannya untuk resource nya karena dia kan memakai 2 os kan jadinya karena dia run linux yaitu wsl yang run ini bertujuan agar optimal, tapi biasanya ini tidak manual karena sudah di atur oleh docker Desktop .

install guide nya di <https://www.docker.com/>

setelah berhasil install cek dengan :

```
docker version
```

```
docker version
Client:
 Version:           29.8.1
 API version:       1.56
 Go version:        go1.27.1-X:nodwarf5
 Git commit:        4a63305d74
 Built:             Fri Sep 18 15:27:28 2026
 OS/Arch:           linux/amd64
 Context:           default

Server:
 Engine:
  Version:          29.8.1
  API version:      1.56 (minimum version 1.40)
  Go version:       go1.27.1-X:nodwarf5
  Git commit:       464cd50c3d
  Built:            Fri Sep 18 15:27:28 2026
  OS/Arch:          linux/amd64
  Experimental:     false
 containerd:
  Version:          v2.4.1
  GitCommit:        f2551031d7276a770f65f98c9b52e57e7dad07e8.m
 runc:
  Version:          1.5.2
  GitCommit:
 docker-init:
  Version:          0.19.0
  GitCommit:        de40ad0
```

kalau muncul client dan server seperti ini maka docker install berhasil

# Docker Registry

adalah tempat menyimpan docker images

kita bisa menyimpan image yang kita buat bahkan image orang lain dan bisa di gunakan di docker daemon dimanapun selama bisa terkoneksi ke Docker Registry

Contoh Docker Registry :

1. Docker Hub
2. Digital Ocean Container Registry
3. Google Cloud Container Registry
4. Amazon Cloud Container Registry
5. Azure Cloud Container Registry

2-5 (berbayar)

# Docker Image

Docker Image mirip dengan installer aplikasi yang terdiri dari aplikasi dan dependency
Sebelum kita menjalankan di docker kita harus mendownload Docker Image aplikasi tersebut

untuk melihat docker image yang ada di docker demon :

```
docker image ls
```

Download Docker Image :

```
docker image pull namaimage:tag
```

tag adalah version image nya

Hapus DOcker Image :

```
docker image rm namaimage:tag
```

# Docker Container

jika docker image seperti installer aplikasi maka docker container mirip seperti aplikasi hasil installer nya, dari satu docker image kita bisa buat beberapa docker container asalkan nama docker container nya berbeda, jika kita sudah buat container kita tidak bisa hapus image nya. hal ini dikarenakan sebenarnya docker container tidak mengcopy isi docker image tapi hanya menggunakannya isinya saja.

jadi terlihat seperti installer tidak juga itu bedanya

# Status Container

Saat kita membuat container secara default container tesebut tidak akan berjalan

cara melihat container yang sedang berjalan di docker daemon :

```
docker container ls -a
```

dan

```
docker container ls
```

yang -a untuk melihat semua kontainer yang berjalan dan tidak berjalan kalau tidak pakai -a dia cek yang berjalan saja

cara membuat container :

```
docker container create --name namacontainer namaimage:tag
```

cara menjalankan container :

```
docker container start containerID/namacontainer
```

cara stop container :

```
docker container stop containerID/namacontainer
```

cara hapus :

```
docker container rm containerID/namacontainer
```

# Container Log

kadang saat terjadi masalah kita ingin melihat detail log aplikasinya , ini bertujuan untuk debugging

cara melihat log dari awal hingga akhir :

```
docker container logs containerID/namacontainer
```

cara melihat log realtime :

```
docker container logs -f containerID/namacontainer
```

# Container Exec

saat kita membuat container aplikasi yang terdapat di dalam container hanya bisa diakses dari dalam container

oleh karena itu kadang kita perlu masuk ke dalam container nya itu sendiri

unutk masuk ke dalam container kita menggunakan vitur container exec dimana digunakan untuk esekusi code program yang terdapat di dalam container

```
docker container exec -i -t   containerID/namacontainer /bin/bash
```

rata2 semua apk di buat dari linux dimana di linux ada bash script nya

-i adalah argument interaktif, menjaga input tetap aktif (apa yang kita kirimkan di kirimkan ke esekusi bash nya)

-t adalah argument untuk alokasi pesudo-TTY (terminal akses)

Dan /bin/bash ini adalah contoh kode program yang tedapat dalam container

# Container Port

Saat menjalankan container, container tersebut terisolasi di dalam docker

Artinya sistem Host (misal laptop kita) tidak bisa mengaskes aplikasi yang ada di dalam container secara langsung salah satu caranya adalah harus menggunakan container exec untuk masuk ke dalam container nya

Biasanya sebbuah aplikai berjalan pada port tertentu misal saat kita menjalankan aplikasi redis dia berjalan di 6379 kita bisa melihat port apa yang di gunakan ketika melihat semua daftar container

## Gimana caranya akses Container?

### Port Forwadding

Docker memiliki kemampuan untuk melakukan port Forwadding yaitu meneruskan sebuah port yang terdapat di sistem host nya ke dalam docker container

Cara ini cocok jika kita ingin mengekspos port yang terdapat di container ke luar melalui sistem Host nya

Untuk melakukan port forwadding container harus di port sedari awal, jadi kalau sudah punya container tapi belum di port forwadding maka harus membuat dari awal :

```
docker container create ---name namacontainer --publish posthost:portcontainer image:tag
```

jika ingin melakukan port forwadding lebih dari satu, kita bisa tambahkan dua kali parameter :

```
--publish
```

--publish juga bisa disingkat menjadi -p

# Container Environment Variable

Saat membuata aplikasi, menggunakan environtment variable adalah salah satu teknik agar konfigurasi aplikasi bisa diubah secara dinamis

Dengan menggunakan environtment variable, kita bisa mengubah-ubah konfigurasi aplikasi, tanpa harus mengubah kode aplikasinya lagi

Docker Container memiliki parameter yang bisa kita gunakan untuk mengirim environtment variable ke aplikasi yang terdapat di dalam container

## Menambah Environment Variable

bisa menggunakan perintah --env atau -e :

```
docker container create --name namacontainer --env KEY="value" --env KEY="value" image:tag
```

--env bisa banyak jika mau dua bisa seperti contoh .

# Container Stats

Saat menjalankan beberapa container di sistem host penggunaan resource seperti CPU dan memory hanya terlihat digunakan oleh docker saja

Kadang kita ingin melihat detail penggunaan dari resource untuk tiap container nya

jalankan :

```
docker container stats
```

# Container Resource Limit

Saat membuat container, secara default akan menggunakan semua CPu dan Memory yang diberikan ke Docker dan akan menggunakan CPu dan memory yang tersedia di sistem Host (linux)

Jika terjadi kesalahan misal container terlalu banyak memakan CPU dan memory maka bisa berdamapak terhadap performa container lain atau bahkan ke sistem host

Oleh karena itu ada baknya ketika kita membuat container kita memberikan resource limit terhadap container nya

## Memory

Saat membuat container kita bisa set memory yang ingin di pakai dengan menggunakan --memory untuk ukurannya yaitu b (bytes), k (kilo bytes) m (mega bytes)

## CPU

Kita juga bisa set cpu yang ingin digunakan dengan menggunakan parameter --cpus, jika misal kita set nilai 1.5, artinya container bisa menggunakan satu dan setengah CPU core

```
docker container create --name smallnginx --memory 100m --cpus 0.5 --publish 8081:80 nginx:latest
```

# Bind Mounts

Bind Mounts merupakan kemampuan untuk melakukan mounting (sharing) file atau folder yang terdapat di sistem host ke container yang terdapat di docker

Fitur ini sangat berguna ketika misal kita ingin mengirim konfigurasi dari luar container atau misal menyimpan data yang dibuat di aplikasi di dalam container ke dalam folder di sistem host

Jika file atau folder tidak ada di sistem host secara otomatis akan dibuatkan oleh Docker

Untuk melakuka mounting bisa menggunakan parameter --mount ketika membuat container

## Parameter Mount

1. type = tipe mount, bind atau volume
2. source = lokasi file atau folder di sistem host
3. destination = lokasi file atau folder di container
4. readonly = jika ada maka file atau folder hanya bisa dibaca di container tidak bisa ditulis

Cara mounting bisa menggunakan :

```
docker container create --name namacontainer --mount "type=bind,souce=folder,destination=folder,readonly" image:tag
```

# Docker Volume

Fitur Bind Mounts sudah ada sejak docker versi awal, di versi terbaru direkomendasikan menggunakan Docker Volume

Docker Volume mirip dengan bind mounts, bedanya adalah terdapat management volume, dimana kita bisa membuat volume, melihat daftar volume, dan menghapus volume

Volume sendiri bisa dianggap storage yang digunakan untuk menyimpan data, bedanga dengan bind mounts, pada bind mounts, data disimpan pada sistem hosy, sedangkan pada volume, data di manage oleh Docker

## Melihat Docker Volume

Saat kita membuat container, dimanakah data di dalam container itu disimpan?, secara default semua data container disimpan di dalam volume

Jika kita coba melihat docker volume, kita akan lihat bahwa ada banyak volume yang sudah terbuat, walaupun kita belum pernah membuatnya sama sekali

Kita bisa gunakan perintah berikut untuk melihat daftar volume :

```
docker volume ls
```

Untuk membuat volume :

```
docker volume create namavolume
```

Untuk hapus volume (pastikan volume tidak di gunakan) :

```
docker volume rm namavolume
```

# Container Volume

Volume yang sudah kita buat, bisa kita gunakan di container

Keuntungan menggunakan volume adalah, jika container kita hapus, data akan tetap aman di volume

Cara menggunakan volume sama dengan bind mount, kita bisa menggunakan parameter --mount namun dengan menggunakan type volume dan souce nama volume

Jadi kalau bind mount disimpan di host nya kalau volume disimpan di docker

```
docker volume create mongodata
```

```
docker container create --name mongovolume --publish 27019:27017 --mount "type=volume,source=mongovolume,destination=/data/db" --env MONGO_INITDB_ROOT_USERNAME=daffa --env MONGO_INITDB_ROOT_PASSWORD=abogoboga mongo:latest
```

# Backup Volume

Sayangnya, sampai saat ini, tidak ada cara otomatis melakukan backup volume yang sudah kita buat

Namun kita bisa memanfaatkan container untuk melakukan backup data yang ada di dalam volume ke dalam archive seperti zip atau tar.gz

## Tahapan Melakukan Backup

Matikan container yang menggunakan volume yang ingin kita backup

Buat Container baru dengan dua mount, volume yang ingin kita backup, dan bind mount folder dari sistem host

Lakukan backup menggunakan container dengan cara mengarchive isi volume, dan simpan di bind mound folder

Isi file backup sekarang ada di folder sistem host

Delete container yang kita gunakan untuk melakuka backup

## Menjalankan COntainer Secara Langsung (efektif)

Melakukan backup secara manual agak sedikit ribet karena kita harus start container terlebih dahulu, setelah backup, hapus containe nya lagi

Kita bisa menggunakan perintah run untuk menjalankan perintah di container dan gunakan parameter --rm untuk melakukan otomatisasi remove container setelah perintahnya selesai berjalan

```
docker container run --rm --name ubuntu --mount "type=bind,source=/home/daffarmd/afun/docker-fun/backup/,destination=/backup" --mount "type=volume,source=mongovolume,destination=/data" ubuntu:latest tar cvf /backup/backup.tar.gz /data
```

Kenapa ubuntu karena kita membutuhkan image yang bisa triger images itu off secara otomatis

Pastikan container yang memakai volume tersebut sudah dihentikan (stop) sebelum proses backup, agar tidak ada proses tulis (write) yang sedang berjalan dan hasil backup tetap aman tanpa corrupt.

# Restore Volume

Setelah melakukan backup volume ke dalam file archive kita bisa menyimpan file archive backup tersebut ke tempat yang lebih aman misal ke cloud storage

sekarang kita akan coba melakukan restore data backup ke volume baru untuk memastikan data backup yang kita lakukan tida corrupt

## Tahapan untuk melakuka restore

Buat volume baru untuk lokasi restore data backup

buat container baru dengan dua mount, volume baru untuk restore backup, dan bind mount folder dari sistem host(lokal) yang berisi file backup

Lakukan restore menggunakan containder dengan cara meng extract isi backup file ke dalam volume

Isi file backup sekarang sudah di restore ke volume

Delete container yang kita gunakan untuk melakukan restore

Volume baru yang berisi data backup siap digunakan oleh container baru

# Docker Network

Saat kita membuat container di docker secara default container akan saling terisolasi satu sama lain, jadi kita mencoba memanggil antar container, bisa dipastikan bahwa kita tidak akan bisa melakukanya

Docker memiliki fitur Network yang bisa digunakan untuk membuat jaringan di dalam docker

Docker menggunakan Network, kita bisa mengkoneksikan container satu dengan container lain dalam satu Network yang sama

Jika beberapa container tedapat pada satu Network yang sama, maka secara otomatis container tersebut saling berkomunikasi

## Network Driver

Saat kita membuat Network di docker, kita perlu menentukan driver yang ingin kita gunakan, ada banyak driver yang bisa kita gunakan, tapi kadang ada syarat sebuah driver network bisa kita gunakan

Bridge, yaitu driver yang digunakan untuk membuat network secara virtual yang memungkinkan container yang terkoneksi di bridge network yang sama saling berkomunikasi

Host, yaitu driver yang digunakan untuk membuat network yang sama dengan sistem host, host jalan di docker linux, tidak bisa digunakan di mac atau windows

None, yaitu driver untuk membuat network yang tidak bisa berkomunikasi

untuk cek list network yang ada pakai :

```
docker network ls
```

untuk membuat network :

```
docker network create --driver namadriver namanetwork
```

Untuk hapu network :

```
docker network rm namanetwork
```

# Container Network

Setelah kita membuat network kita bisa menambahkan container ke network

Container yang terdapat di dalam network yang sama bisa saling berkomunikasi (tergantung jenis driver network nya)

Container bisa mengakses container lain dengan menyebutkan hostname dari container nya, yaitu nama container nya

## Membuat container dengan network

tambahkan --network ketika membuat container :

```
docker container create --name namacontainer --network namanetwork image:tag
```

Menghapus container dari network:

```
docker network disconnect mongonetwork mongodb
```

Menambahkan container ke network:

```
docker network connect mongonetwork mongodb
```

# Inspect

Setelah kita download image, atau membuat network, volume dan container/ Kadang kita ingin melihat detail dari tiap hal tersebut.

Misal kita ingin melihat detail dari image, perintah apa yang digunakan oleh image tersebut? environtment variable apa yang digunakan? atau port apa yang digunakan?

Misal kita juga ingin melihat detail dari container, Volume apa yang digunakan? Environment variable apa yang digunakan? port forwarding apa yang digunakan? dan lain-lain

Docker memiliki fitur bernama inspect, yang bisa digunakan di image, container, volume dan network

Dengan fitur ini, kta bisa melihat detail dari tiap hal yang ada di docker

## Menggunakan Inspect

Image : docker image inspect namaimage

Container : docker container inspect namacontainer

Volume : docker volume inspect namavolume

Network : docker network inspect namanetwork

# Docker Run

Perintah `docker container create` hanya membuat container tanpa menjalankannya, sehingga kita perlu menjalankan `docker container start` secara terpisah. Docker menyediakan perintah `docker run` yang menggabungkan kedua langkah tersebut (create + start) menjadi satu perintah.

Berikut adalah flag-flag umum yang sering digunakan pada `docker run`:

## Flag -d (Detach)

Secara default, `docker run` akan menjalankan container di foreground (attached), artinya terminal kita akan "terkunci" menampilkan log container. Dengan menambahkan flag `-d` atau `--detach`, container akan berjalan di background sehingga terminal bisa tetap kita gunakan untuk perintah lain.

```
docker run -d --name namacontainer image:tag
```

## Flag -e (Environment Variable)

Flag `-e` atau `--env` digunakan untuk mengirim environment variable ke dalam container. Ini sangat berguna untuk konfigurasi aplikasi seperti password database, mode debug, dll. Bisa digunakan berkali-kali untuk multiple variables.

```
docker run -d --name namacontainer -e KEY1="value1" -e KEY2="value2" image:tag
```

## Flag -p (Port Publishing / Port Forwarding)

Flag `-p` atau `--publish` digunakan untuk memetakan port dari host ke container (`host_port:container_port`). Tanpa ini, aplikasi di dalam container tidak bisa diakses dari luar container.

Bentuk lengkapnya mendukung binding address spesifik:

```
-p 127.0.0.1:3306:3306   # Hanya bisa diakses dari localhost host
-p 3306:3306             # Bisa diakses dari semua interface host
```

Mengikat ke `127.0.0.1` lebih aman karena port hanya terbuka di localhost, tidak terekspos ke jaringan publik.

## Flag -v (Volume)

Flag `-v` adalah bentuk singkat dari `--mount type=volume`. Digunakan untuk mounting named volume atau bind mount ke container. Formatnya:

```
-v namavolume:/path/di/container          # Named volume
-v /path/host:/path/container             # Bind mount
-v namavolume:/path/container:ro          # Read-only
```

Keuntungan menggunakan named volume: data tetap aman meskipun container dihapus, dan dikelola oleh Docker.

## Contoh Lengkap: MySQL Container

Berikut contoh penggunaan gabungan flag `-d`, `-e`, `-p`, dan `-v` untuk menjalankan MySQL:

```
docker run -d \
    --name mysql-dev \
    -e MYSQL_ROOT_PASSWORD=rootpass \
    -e MYSQL_DATABASE=app_dev \
    -p 127.0.0.1:3306:3306 \
    -v mysql_dev_data:/var/lib/mysql \
    mysql:latest
```

Penjelasan per baris:

- `-d` : Jalankan container di background (detach)
- `--name mysql-dev` : Beri nama container "mysql-dev"
- `-e MYSQL_ROOT_PASSWORD=rootpass` : Set password root MySQL
- `-e MYSQL_DATABASE=app_dev` : Buat database "app_dev" otomatis saat pertama kali start
- `-p 127.0.0.1:3306:3306` : Map port 3306 container ke localhost:3306 di host (hanya bisa diakses lokal)
- `-v mysql_dev_data:/var/lib/mysql` : Mount named volume untuk menyimpan data MySQL secara persisten
- `mysql:latest` : Image yang digunakan

> **Catatan:** Jika volume `mysql_dev_data` belum ada, Docker akan membuatnya secara otomatis. Data di dalam volume tetap aman meskipun container dihapus dengan `docker rm`.

# Prune

Docker memiliki fitur bernama Prune, yang bisa digunakan untuk menghapus data yang tidak digunakan

Misal container yang sudah stop, image yang dangling, network yang tidak dipakai container mana pun, volume yang tidak terpakai, build cache dan lain-lain

Semakin lama kita pakai docker, semakin banyak "sampah" yang menumpuk (sisa-sisa percobaan seperti container yang sudah stop atau anonymous volume) yang memakan disk, jadi prune berguna untuk bersih-bersih

Tiap jenis data ada perintah prune nya sendiri-sendiri :

```
docker container prune
```

Menghapus container yang sudah stop, container yang sedang berjalan aman tidak akan terhapus

```
docker image prune
```

Menghapus image yang dangling, yaitu image yang tag nya jadi `<none>` (biasanya sisa rebuild image)

```
docker network prune
```

Menghapus network yang tidak digunakan oleh container mana pun

```
docker volume prune
```

Menghapus volume yang tidak terpakai

```
docker builder prune
```

Menghapus build cache

```
docker system prune
```

Gabungan semuanya sekaligus : stopped container + network yang tidak terpakai + dangling image + build cache. Catatan : volume secara default TIDAK ikut terhapus, volume baru dihapus kalau kita tambahkan --volumes

Semua perintah prune akan meminta konfirmasi (y/N) dulu sebelum menghapus, jadi tidak langsung hapus begitu saja. Kalau ingin skip konfirmasi (misal untuk automation/script) bisa tambahkan -f atau --force

## Hati-Hati Prune

Prune menghapus data secara permanen dan tidak bisa dikembalikan, jadi harus hati-hati :

1. `docker image prune -a` akan menghapus SEMUA image yang tidak dipakai container apa pun, bukan cuma yang dangling, akibatnya kita harus download ulang image nya

2. `docker volume prune` adalah yang paling berbahaya, volume yang "tidak terpakai" bisa jadi sebenarnya berisi data penting, misal volume database yang containernya cuma sedang stop. Sejak Docker 23, volume prune secara default hanya menghapus anonymous volume (yang namanya acak/hex panjang), named volume baru ikut dihapus kalau ditambah -a atau --all

3. `docker system prune --volumes` lebih berbahaya lagi karena volume juga ikut dihapus

Sebelum prune ada baiknya cek dulu berapa banyak "sampah" yang ada dengan perintah berikut (read-only, tidak menghapus apa pun) :

```
docker system df
```
