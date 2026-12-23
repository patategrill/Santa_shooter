-- script:  lua

t=0			--temps de jeu
x=10		--abcisse du sprite
y=24		--ordonnee du sprite
mx=-10		--abcisse du missile
my=-10		--ordonnee du missile
vmx=2		--vitesse du missile
vitesse = 2	--vitesse du sprite
etat_missile = true

ex=250					--abcisse de l'ennemi
ey=math.random(5,120)	--ordonnée de l'ennemi
evm=3					--vitesse de l'ennemi

vies=3
points=0


function check_collision(ax,ay,aw,ah,bx,by,bw,bh)
	if ax == mx then
		if ax<bx+bw and ax+aw>bx and ay<by+bh and ay+ah>by then
			mx=-10
			my=-10
			ex=250
			ey=math.random(5,120)
			points = points + 100
		end
	else
		if ax<bx+bw and ax+aw>bx and ay<by+bh and ay+ah>by then
			x=10
			y=24
			ex=250
			ey=math.random(5,120)
			vies = vies - 1
		end
	end
end

function check_vies()
	if vies == 0 or vies < 0 then
		points = 0
		vies = 3
		evm = 3
		t = 0
	end
end

function TIC()
	cls(0)
	
	if btn(0) and (0<y) then y=y-vitesse end
	if btn(1) and (y+8<136) then y=y+vitesse end
	if btn(2) and (0<x) then x=x-vitesse end
	if btn(3) and (x<231) then x=x+vitesse end

	check_collision(x,y,8,8,ex,ey,8,8)
	check_collision(mx,my,8,8,ex,ey,8,8)
	check_vies()

	spr(0,x,y,0,1,0,0,2)
	
	spr(1,mx,my,0,1,0,0,2)
	vmx=vmx+0.5
	mx=mx+vmx
	
	-- Lancement du missile
	if btn(4) and etat_missile == true then 
		my=y 
		mx=x
		vmx=3
		etat_missile = false
	end

	--si le missile depasse la boite, il est reinitialise en (-10,-10)
	if mx > 240 then
		mx=-10
		my=-10
		vmx=0
		etat_missile = true
	end

	spr(2,ex,ey,0,1,0,0,2)
	ex=ex-evm

	-- missile suivant aleatoire qd le 1er a depasser la boite
	if ex < 0 then
		ex = 250
		ey = math.random(10,120)
	end

	print("Points : ")
	print(points, 45, 0)

	print("Nb vies : ", 190, 0)
	print(vies, 230, 0)
	
	if evm <= (evm + t) / 1000 then
		evm = (evm + t) / 1000
		if evm > 5 then
			evm = 5
		end
	end

	t=t+1
end
