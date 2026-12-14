package main

import (
	"net/http"

	"github.com/gin-gonic/gin"
)

func RequireRole(roles ...string) gin.HandlerFunc {
	return func(c *gin.Context) {
		session, _ := store.Get(c.Request, "session")
		role, _ := session.Values["role"].(string)

		for _, r := range roles {
			if role == r {
				c.Next()
				return
			}
		}

		c.HTML(http.StatusForbidden, "403.html", gin.H{"role": role})
		c.Abort()
	}
}
