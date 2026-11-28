# E-Barangay
A Barangay Online Document Request and Records Management System, web-based platform designed to improve the way barangay offices handle document requests and manage resident records.

The backend allows the frontend origin from `FRONTEND_ORIGIN` for credentialed CORS requests. Set it to the frontend's full origin (scheme, hostname, and port), for example `https://barangay.example.com`. If unset, it defaults to `http://127.0.0.1:5500`.

How to run the website?

First Step:

    Docker Desktop should be running in the background
    
        - This allows the database and backend to run in port 3000

        - Run database first then the backend

Second Step:

    Run the frontend using port 5500
    
    For Laptop: Open your browser and enter this in your browser url address: "http://localhost:5500/"
    
    For Mobile: Open your browser and enter the ipv4 address of the host device (laptop) (e.g. http://192.168.1.22:5500/)

        Note: IPv4 Address of the host device may vary depending on which wifi is the device connected.
