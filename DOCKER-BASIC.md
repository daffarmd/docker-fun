# Pengenalan Container

Container adalah sebuah aplikasi yang berjalan di atas container manager yang berjalan diatas os bukan os itu sendiri sepertti VM, jadi dia lebih ringan dan juga lebih cepat karena tidak membutuhkan OS sendiri, ukurannya hanya MB berbeda dengan VM yang 

Kalau kita pakai container kita bisa mem-package  aplikasi dan dependency-nya tanpa harus menggabungkan sistem operasi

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

install guide nya di https://www.docker.com/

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

Docker Image mirip dengan installer aplikasi yang terdiri dari  aplikasi dan dependency 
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

Cara ini cocok jika kita ingin  mengekspos port yang terdapat di container ke luar melalui sistem Host nya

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


