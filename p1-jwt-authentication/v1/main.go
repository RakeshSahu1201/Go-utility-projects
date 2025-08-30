package main

import (
	"fmt"
	"main/controllers"
	"net/http"
)

func main() {
	http.HandleFunc("/register", controllers.RegisterUser)
	http.HandleFunc("/login", controllers.LoginUser)
	http.HandleFunc("/welcome", controllers.WelcomeUser)
	http.HandleFunc("/refresh", controllers.RefreshHandler)
	http.HandleFunc("/logout", controllers.LogoutHandler)

	fmt.Println("Server running on http://localhost:8080")
	http.ListenAndServe(":8080", nil)
}
