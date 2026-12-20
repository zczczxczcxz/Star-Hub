-- ============================================================================
-- STAR HUB | butterfly squad  (launcher - self contained, re-executa apos troca de servidor)
-- ============================================================================
-- STAR HUB SOURCE BEGIN (next line)
local __STARHUB_SRC = [==[
-- ============================================================================
-- ===== PARTE 1/22 =====
-- STAR HUB | butterfly squad  (interface StarHub_base4 + funções 22 Hub)
-- ============================================================================
local P=game:GetService("Players")
local T=game:GetService("TweenService")
local U=game:GetService("UserInputService")
local R=game:GetService("RunService")
local S=game:GetService("Stats")
local M=game:GetService("MarketplaceService")
local H=game:GetService("HttpService")
local LP=P.LocalPlayer
local MS={}
local L={BindsRegistry={},ActiveStates={},HotkeysItems={},RefreshHotkeysLayout=function()end,BindRefreshers={},FactoryMy={},ConfigHooks={},Controls={}}
if getgenv then getgenv().SCRIPT_UNLOADED=false end
local SU=false
_G.HUB_INJECTED=false

-- CORES STAR HUB: ROSA + ROXO (mantidas do StarHub_base4)
local C={
	Bg=Color3.fromRGB(12,6,22),
	Panel=Color3.fromRGB(26,14,44),
	Purple=Color3.fromRGB(139,70,230),
	Pink=Color3.fromRGB(255,70,160),
	Text=Color3.fromRGB(248,240,255),
	Muted=Color3.fromRGB(170,150,190),
	Card=Color3.fromRGB(44,18,78),
	Stroke=Color3.fromRGB(190,110,255),
	AccentText=Color3.fromRGB(254,254,255)
}
local Th={
	Background=C.Bg,BackgroundAlpha=0,TopBar=C.Panel,BottomBar=C.Panel,
	Accent=C.Purple,AccentHover=C.Pink,AccentText=C.AccentText,
	Text=C.Text,TextDimmed=C.Muted,Element=C.Card,Hover=C.Card,
	Border=C.Stroke,Panel=C.Panel,Off=Color3.fromRGB(58,58,72),Red=C.Pink
}
-- aliases para o código do 22 Hub (que usa Theme.*)
local Theme=Th

local CENTER_IMAGE = "rbxassetid://0"
local LOGO_ID = ""
local WAND_ID = ""

local IMG_B64 = {
	logo = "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",
	wand = "iVBORw0KGgoAAAANSUhEUgAAAQ4AAAGiCAMAAAAhsdgCAAABIFBMVEUlHiLZ2eWhWplcVmSdl6hrW5H256anyt3fruX79uHXV6HryG3liSldMFc4MVOqpdVTSjbYzrJtZlJHMC+5PYuIM27y6c7MYsOzpJNCOIP//wCSi3LDPI2OZ1fcr2DGtqKFemetn5GNbzr/AACXecSakHe0k6J1iJOmklrf0rQ5Rk/Gq7FRSTnJqq/LqKn/AP9/fH+mdpmJemo+N4AAAP88QTx7b1rIosEA/wBFOy6qfJ3/f/9/FX9/fwD//3/Rya1xZ8B+gXrwwj0AfwB/f/+Zf3+RkW2qqv//f38AAAD9/f2wktKXvNWuru4EAgVxZrnR5u7///76666tjdGvsOyTi6nvvU/lVKP7+Mzvw1KWlKqruNJnU42rxdNCN3eHLW6PpaZRAAAAYHRSTlP3/v74/v7///wt/////v7/3lGo6///S/9p/wGR//7/X5GN/wH/cR///TH/lbXoJAECH3n/Af59swG4VgICAgKA////AgIKBwMCAP/+///+//8G/////v////////7//v+L98j9AAA0h0lEQVR42u2dC0PbSLKoWy8b47FkcGAcCBCSkNcku5nZ9+PsnnMf51wbcBC2M7ZlM///X9yuqu5Wt9SSZSbBk9jaTBYIButTvau6m/XsV8z/NBp7Z4249w1dMb+j0ltixa889zqMdX5qfEM0uu86rNN+ehaviiPuemyA1/43wiPuNY7FLbF9LiFxVRy/7/UaT+GVnu973xCPCwa3hI+5042rSgcH97s2wFj0+QU84t7RN4DjjHPw+R05PgMBqSgdnEYXvh9eCS9mA9b9+u3p815jnz9hcU8eGIE3cQUcnMY50HD64vIHg/Y3oC7wjLWbAr3Zi5fi4DTA4HjqhaAu7PxrFw9uRz1SFXEl/Cbbe8twCBra61A8vEYv/votB9OeMSpMnkdOOp5maaB4nH314vHUclsD7/Bf5dJxnqcB4vH068bBDWnHFA4hH1mxZzl7k6MBzqX9m9KWeOX3AjfmWe4LgojnRTjiNzYaqC2r+trflDTlDKnG42mRdHCJemelAdqyWij2/AsnYiAeKwHf44bUcmMQVJ3r8qFLR7w/yCmYfFXnzUqqygWt++YL0Wgct/eP91agccTd5WDg9u0Pmu1puscygYprwwHachGv8uv39hn725fhgZEAvJ94NV2x3lifcrKjHI7nMTe+PMPpF0BcJfTAZGkw+OkLGJDnKMOYae+tpCuh9cay5oMZvyac2Rn2udycVX7HjX2I8vHXfHYjQoLPWpCVVlYYeIn9OZO6nOWVBVUlSIpfVPnmIFdiXuvL4BBv9KTFcXcO44q60i7SFVKXd40MjiNUL69IOEToUcW3/At+d+fEbaHNrvCKOL2q8XgDONyTDirwr/ErhncxpQPUnfl+v5hhpdAjJtk4cd3Ossi+8PbLsfDfwAXjwHVPWDX3/7xUV0jyO40MDrSjhcJRNfTgGeAF0XA53b0iXdFvOG6kV1yBCYl+i/+GA/wV1XSFFd8ZGMbBsdBrgSP+aVAqHBh67FXAcdiB9/roEeCw+yJxozHncHb85z/ve57Xbnc67ba3v//TRbf7piFRxMVes3XgPuL6WEk84jNLgJ4XjxTHEQmHX4aQa8txXMnsd1z3yRPA8Sb/VulO43ive7HvMSZKudrFv9bev+juCVWKnxdIxwEnfgLiUeE9PS3VFbKmwtmySpajYujBhYPLJRcOjqMDOMybeU532Ojut1MS/KOw1eIi0mqFofwqY97+8ZkgYrMdHMcTFI/jZeKxXFf6/fcoHrHAQcBN4XDEZVY9KjnBA4nDNKVHpCHdp215z2HLC1x3fJlew7Hrzr2QvoG9e7pnIRKDn2j98oiLB7ce+/HS6NBIZuGedoz7MhwF04TD0V6URNH19XUUOY5pTJcYUu5WOoADnhzTn1yMcnEmWbDQMzngX/B3xP/zXa/FiMgxEYl1fQQc8EtIW3oV3pOv3dc1XJEJhO4tRhz0Cs9PQzBnlFzLS70QjGl56HFEav0IpaOlKxfe0ZtjYsFac9en24eLaAyH4lP6wuXl2J0jEibTtVg3HYCDiwcXwe4ygeXC9Cd5X/y2RuK2Rk426lbKcsYMXXFSGHA51UMPlGMXcdCTi5UJ3dsXLIKxQCHlofgaByERQTNydITCAZLcAuZVcMR60OFEEsb1aHRt8KCoO+Y46BW6IXWikXodf2UkxWO5X0Mcj+ByhZ2jwoSEEc7HSjUuUwEZFmNxsWnGleYQf1L8Rwx6W7+4iINr5EVlQwq3ld7V9XXi5At+TDhyXTgMGhoPb6lfIxxPkAePokGxcRQAYTDPlRaCCAxtOPCfdWS+ewcZYfscMxSsybQIh7scB1oaT8j8yBD668jJG1Mmau7+TMNhvmwkOS6PTCUO0Bew+5AbxdQpDgOfjMQl3T3RuMzjuJSoUhs79hDIMQ/QSFVIV5ZLhyYcjgFjBJ/p4iFyVEahUzjz85ZjlBEPByPN58twHDyBN0thwX4j7oIBZYH5+IXhGFqvS42PkBUBpAtkOQ10s4Rjie04V8IRpXYDLt0q0r2B5WfCr8x2TOEYSRwjjYe3LOzZEz7wEeLglo5rPdzH3E/Ff6hzUVeEl2ZQst9EQKDMwXEcoHWiPHFpGSzJGA4rDrQEiGOPv2t/nOqKEqaR/EgTj7IOAw9KKULCwINfkISDzRirp2yEGGAYeNwVuMHcg2s+T6OyrHEdglUl1wRe1lU4Dnt/rRKC4UMejSQOurmMtlyAKYWX6KYjyeO4HiVOBV9LgoYxAZkPyMF5QifdqikdPLAQwVYmaeGx6jjnYfAHuCHxwKSIctqyqFQLwZz0riSOvG/ZR89yDLqSmo6RfJlQlJFpPUqMqcjguNknWT5APck8azIbbkqC4RW+hYxOfS1EL2SoF74QNYaSIrdCztI1LMfI9JgmDv6o24jDLINxHKMsjpFmPUpDMQjouPF4RF4QzJ6fcZtDDMGZTNQ8nhosfD9JkoVz48CHnkdQJJGM1oCAIA8RhZWUmI504RjZcGRd7SHHAd1L03TkcGjiUZrXHpHx4OJx4J60wGroT5c+ECwYgID437mpX13xP1eJc3NzA0wcxxdZXCtQEXxK0wMeJ8KTl1cs90y3Uo7DBy/FMOqYmVGHgUN8MKoQqYscDqzHAXgVN5OjXfoB6sjbV/5Nv39DF6BAHgtHfAX+bUEzXBi6KUdDLgf+oZXqSrxcOKS3zOAYGTgcsKUM9Ws26+uOZWRGs/T/VawH2WVu++Guw7EeWgEMcYf+jbpxTiORODQegORm8Qq/veUaFhVcDMPiNGRFh2WGPRWOJI29ynDscxw/GZaU4xiNcq+DP+KlQbl4UEoBDjYcm7IhYTg6jBsHadCVGDyAiE8646bGB+XDb4nWRakhbeyn2UoVHBCIMSidBeOkb7MdGo+RJh5eSWhKY3Ywd6hnavwKhGSYd+wsNBxcPm4yV/LqLUsjFxnDowEZDMrHLNKAVOG4LsPRB0vEeNzGLale68jhgM/5f44yOcUPJZY9wwyNsYcwosS8YSkb9QIe9at6MvNEkK+HLj7yKGnkGDXBUUTuMYvDcLTcLHY4Dv6qsV4IS66zl4jJHEWxU/ZUDjH2uhxq0QKKBoexWFxdGdKx0EWD7GkGB6iQ/xZ+4ljEs5qDOS+LwY5T4UiurTjMkgeG6awBjkUvk+ZxZMpAqpJmfxuAI0xjJ85jDB3Vt/6CfIhJIyKhcBbKnuZx1euvlIAMVQ3Nw1mEAvF4jumTY0/Ri3GcAY5wNtaj1YIXj5IKo3Mf0JaysR53gSNgrxZCEuoW2ViAH7Hpi/zi4go0xlMVASkf7xplzUC//I5GMnjQSh4Mev2zmYFjVIDDMZNhy9v4ay9+J+INVdPAG7my3K0yGFfwgx1lQOqW77havArRWenVkUIeR2hHmZGU2nA4mdYJu2D/hrDDkI6l2iKsaVxkSIPLtKKBPvHVwuI81N1fLfr9Sb+/KPwWEah5MrAbytAdCyoWLxejxvpL1D+PY3DBzjAK0/9hVEBDc0ueOUJkzuh6orSDHgBSDF+3mEmGRlTnwjGZTLh45HjUDUu78ERGqApEEJZYeMT6/Hml55vi6GalowDHSIdZoC4YdHhp3oo03l5l/Id5pyAcnMbtRBMPqS/mC68wTPX0ApFrWz9AT4U5y4yhBcdPhMOwHSOrpx0ZlodidUsCx12sFm0AjSRzU3irmihcOZPb28mto4uH4JF55dXCFwZV2dNgYGk8QWtl4Pc/Cw6baGEYZvolm/nAKvc4rVKAbHhJ5pboTnVj0r+t3QIRXTzou7JByVUdf6R04Px/Ud6cxm8OuXN7tdxV8ntyMr2WP2dsh7Nj9hRGOo5cbTHORcU8OFDFP7Cib3M0wDDU64Zw1E4Bx+3EyVCrX1muUMqH+CvMZC4fTMOROhaL0MMTdkpwOJnoLcWBkbqR8bTN2awYRfROS9rsNDgORxeDRb/WbNYQhyEenIcNRzKT+iIMyNjs08a4yMBcm1CEI+NdXMCxp+HgIYesql5nc8AsDjSnh5miNapKGhWwxILjqm7cNQgH4aj1De1I6lbpQHsayPiUzIc+WJ5fgJIt3hSlcSfgWf6thWE81TFoGDjyflozp9TZlBEHAAEjt1hcLbu45Wh+IhxZ8Sh6hc8w/hjK8OMOvcuReBu5JRfSNWRuLV8wlVGprA06BRKlgOzY5sX+I1WVlqzQYGTOFs5N/glnvsKF45PEkbEedhj1G1jaB2IocYz1nBLehjn5pDzlyGI7si15TOEq4UgLhP3cyIdSFRE0okZTaaO+KKPBheNUw7FMPBbocOD3hpcp+nmqLnkay3GMHB1HG8o/jqx0FNMYZTNAUjexQhdmIty0aI7rJURNQwfCYSS6QQHhmCoct31nOQy4PDMca6GXi600oLxXikPvyJ8xbN9j+cdRVcF8edCWEKsFVDFNGntpPyWAxYVayUsTiSSJosQUjqnCkYk9imjcOJ7IE+lXukJK9zKLGtOBhJHtlkZmNMaw3oE4IlklXRFHn6oOtNhBlby5qoRGmScVkMR3XXecKOFofvqUKgvnoZxLEl1eJnYYwAOUMe3CeNi6ttIg6SjFkaTTTVgrDce+VjQuylnS+mBmQRnbg2G+O1cJL9QbM0VPKphfJZfQTHT9hEpfYEdNHFI8Ivw+/qJEmBzzxzkwyJj2pFyoc9o0RVeW6yU4oIXEeheyRbsMB//rpm/nASUfGOwhHKaq6MkpyAb2KyMlHFMDhxQPFCL4PuJWv8ldHtoqWWXiD8Cz06iMwyccYAQDxBEtwxFZpMOfUVXbC+TcBs8rWIYGj0O5S0nwkWP/1k9IOJqcxtTA0a+TcGDP+5FLdmaR57Fg4NeVeGBnzzoY61wX3lIWx9OY4dSqd28ckT/GUnc4lyWwaJ56FWk5ErCLQAPnxuA2QQ0mIBwZ6eCxxwKF48kT/n38G/3ECsRxXmHUN0wzAjuN/ui6yGGaOHBFF+vFbWFLyQSXOdrrvJ3yx/wCoPNIxOf8M89qRhMcKQRVIRwYgXEe06mBA8QjoZEFaEy740iE9pmmlCOCMQzHwHoUzJ2PSkDQfSkc0KOltHyWSscKOJwZhzHjtkK220XIYfMpcI+7hMMFHAlXlU+fMqYUMxf+b2IkAgUpSrsOuoj0hTUVv7dVMGntLMFxLXCAY4EOPi65gLgUxi7L4jALDq4pHAe46rkrggAQjr4FhjCPYsqS46AILIfjFsqEHIcA8kSaXelutXAmBGc7FMFpUDCHvxSHMAGQkeL0D9pSHog5xVpWgAOFYwzpiTeXPUNPRufCZmhBFVrSJyggfgKJ/adPdhyLBPXkCc74CKesgKQ6w8VjrnCMC7TFsbYj8zhodJDhKgNqWielMUcuwwfhGJNwkCHFCpiyHEoyVD0cPQuYD3AYmnCYOMB6JENULMDh52oEidQZ/kDDtNrkFawBjq6vS/NSgYMmNcTkIDceDscxWgmHo3B4CsdcWI66NRkTUZh7ScIxJVOawVGbOMIl43fa0xcUkVdyhKREW8pxqF68QzPjTFuvUNRwSgP3TMEDcMwg3Z7PpcPj+pxTEwNIFF3ypCW5IeGY5k0pqkvig6HxEUZUmM/x2ONO4SjQltKbSntxCY01MRoLQW2hCaoSHply2Ewa0nAeiNIlD4deFUiGJuz8VvoiIM3iqCGOPk+DE7yK8jkqH3pYVBBtF7u2LFOWkdQVMB1HTC7ugV5LYtQFbWMN+i9KxuhmQ6kr9JYGfr0URZ3W1siAVOKo6cZjMoH7gNG58nra4pVI9Eu0pTgoNXqtTM6kyxUL4Fui60IcFLDmhcNHv/JCNFb4JyUk6kQCr1qBsiCNCWeGTGjV1SKx617iM60OZI/ERktwiKhDLP9isk0TzGbOTTQqwZHJ8J1x6lek6QCrurCqh5OSqJG9RFOKxtTEUZsoUQEmJCnAJGuPIHp9K0pwqC2hBQe2jcpwKDe7T+tZ5AoO0BatqWDFoY/LJApHa/5RZFI8c3iV7SQCChIIXQS4DHB1wevTJ42ATkOTlgmJjGGieVII2jJXOGzGYymOkaPvfkVr4c7B1Y59WSqpJB3oZcfjMHWzVCFNDKHAkkCGhDSatU+E4/TWxCEcjPgm+cGEJAXlRNeWlhrGsxkPmkUvCiuld3DknBmTI4fSmF6XJS561xojUmE6qEoKfuWtmlBB9Zik6pG7eEI7RXVpat9Ts5HTEHIik3Q2JoEqoa/N1fiVqx14m3KpjlqKwdRYRjgD8YjK7Y6Gg/wKDhlIHPyT2ULOLaBU1EruzZncNqdoOWqnikLxS0BOQOv6EMVLfekHsmJ9ifMN3mo4xA05an0yS9sTwQzzuDLh0DoticIhLSlllXU131QsF6n5AEPKFeK7U9laKH5FTeiLNhmzcCitvUxrYo4tZbF3SdL1gZ6admPpvLKH4pGUdDR14+FncWC+8lY255OF1JTJEh4gHN99xz0Nf/yFquIIpQMm/brW1gaJUG1hC45ReYDuZDZEYtpSg/EMI/UyHEpbyHRgEHY3D1QB1xNVUR6G8zuAdw/PtFbwyMHbcrmofffdd9jEL6KBMJxb7oqgu+3oQ0JwKwpH3pY6BS2BkRaQ6ptMsp4uHrB6dDQqqR2nOMix4PzJ/KPqrkBuD+IRjWBJxqR2CjdAUm4XDyB2CjhqBZJUE0EbB/cJfpjWmapTCZmpaW83jyMqGmVIlzzqW5Ayfbae36JTmLkI/2tms1jrCFylurAKQ6YsyULUu6bNGt2VY33sIBwoHhbDQSBrTVEaad5O0iH2hWhADdQMP3f0/1Wh2iGdbCoc7+TkDtNn/rj14Hn+TVKCQwZiOyq5Z3MNh2POfWEWP6U4HGWklgux+reniOO7Wg4HvgJYTKdTRSMzIARmUK3CnOVcy45tNF9Kh6PtT/vH7FZI2MqfwUp8XIBbEH7IYrqvlX4CV1azRUNhkfK4VaHnJ1AbISJIRaiBoEHiAbwcJRdgOpufZGYzPb3tawscFlr/SV7ZMN1JrvN5aGZM1tiIkRm7fpB40NJ9K46RDcdcLPhEx6K13OowI3mLmatKXaW3nAg1UDQ4j1PwLTWCQv+IRQD54tPaJD9Nd2PgaGW2PHIiW1qeXUqvDR8yczQ1mOG+FU6RcKQrrsc5HGldUIpHHbsHqiRq2BEQkdOUhULCodwKFuKFU8rzgEaSnz1dMG1YMetpc2P5qgutWkZvjQl7pg0ud8nZ7tiwZsXDgkOroWvTX+Be6K4kkdMm3PD7HAqFBGIQjaGQDpOG6lM6Mse34HBsC5VMGj5uP5aXDsOaknyURS5p2KGCUr2lkJaAEsFjmt7dFGxirQRHraa/QGlKotUJF1r3KfSLcNhbA1pZz88sA2GZRdKoLmqt5cgyJ4baouFoSRzc6Qb97FqD6Ipq5tI5SLN6K/yrlYZWKFM0aiAbUU44RDNO4Rg4ln5kxn6kzVWxgWtcsH0rBR+SR5KZIhylo4dWHHpvtp6O1wOP5lRUzQWWaZM7UDsNbjWmGRxcnCbG9KW27sHAERg45GYu5krHUZRWbSBOONSXxLDc3DBktnKLh5GteDoqweHc2FYb3ExqU80KyBiiVkDjdGqIxhTHgxbGZFm9Eg6Rq6U4KHO70bdf7BbvdSzrYnJk3xE/QPVaKPS4yaQsNukwZmSxjaCZA9m2b1poiAkYUzYEDVVPX9xUwTHSLJ78gAu3vrlTdiGuKR1H8V4nNacwk61vl6PPUgnPgimL8CwmDpnZKnuqyQZ5Tu5vT/NO5baZgQGGlyexyZXFraSNfJnDaabUyQ+TG/U8YTjKNganMrI3U4sFneR6lBUP+JEpDi4dY2lKjbmOhTY6yXk0DRWYNrHkk+FxyoNWijemqSRxtarnxtrtOOYZHCMzgzX2xwIa77KrLph9TcrMj9RWW1FmXxR02r5uO1ybdMj103VcY1+fTJrCy35KI3YLDiihkeUlcwOVVLHcqV4XtqOeH5rLFzxEaK2toDc2xwIa7cPe/16CQ+zjOkuX1uLWY6PM3HIyzuUs2TmXGxr6uaJm2oJmfci1NKkOksdRw4wfkhWKSTFEcerJSHTkLIspWbou08QRmT4lSjJrqmEE9GipdNBYtzfTt1Wr5/z2jolDjP2wxQLabPqi4SS59H3/Et4M2Q9RAKlBaJrDcTu5FSVRJNKE6X1nkUTQsb2U86h1MQ5VXyySxQxnv/M4nJEeHJhLNRSNnCww66YkWR5cZYxh/ZGTkw7+llRbYYEXaQlNRMIQoAN92SZG6JTJT3Kulha2yO5KDfoLnEb6I8SYGL9kE4r6ksN8VJoWfka5hTxkRRuWVZb203uIxzgx9mTkAqsW++ykOQubBx9lem2uAsSZDv5cdx892YV+POdBibujSqVZR2u04yi7dUAydvVZj0U916YdynfQSTVc+lcumE5+P9/9ymc7xbSzd+jPzFFBLp4jGdmNdRxzGpJrCRz6GD4OvfELeLzHJZETvXKsMvu0BqTmGkhEnAhg7Lo0RZjvWge4umWYrXeoNWyjHSc3wsUK915lBctycaOFYJzd0dXhSJIoihLiQcMdwVyOQudakmI+TgzyAA6jFEZVUqz73GK238wUxEg44MVCOrLjAQt93FYb8YA3OUryW3FaY9ElOEA+9vC0K9+y/TFtZBrJ0jHzAtFYcC0Na5j3oRFRfjeLSWZw4RRhQM3nFgKw09PTTPW4Rjge0X9RHodsWssu4In+Jq2zYnhMTdHa/eJj8g736Si0gi1/d/Sw1FUPJ9e/J/GgSXQ0HrplgPLXLXcg4EXgQ/Q2pnhI6RDDqLlLNBaGlwVNWtshJIeFOyqwJYcZMKuAZAbDhKf1w0FooiBbuks03J0cDqwM80gEkliqCuVx7OAGhjBS6Se5MaCF6FkPZVO0Vk7DF4F50bYfrOSAFSwXgse1TuTNNE8bqHUUmdmfep1rCzeku7twN/W+ORInmrTT6S2NRjUt0jHBsX40PpeCsHX+p6ApmVMUpLH6IYqQvhwLHFYJJOkIBsqWYhfsVW6tV4Q3wzV/h+NwjB6LKgGKgjk22TK2tL/A8dwnYt42i0O0WWhtwJINwPu4xcx+t1G8+wgr3HqedlxlfoFJEj1r4VqiAuNB8+U4EsmD7JuJQeP2VNbIZG10+t20ZrZioCMLU6aubcKU//BQjv+YjqUYB+j/PY7YPBYwiiVvjLNhIcx3yMZTOHibf8uRK+ZDF/2J2Z9VFRBVKsYcJYvjirt11/ctA2ILX6+jL7Wkji+2pzpfUTrwPDTmOaU/Ww/Th2oCOz84KCciTRxQ9RLV0+btpKnKQ9kRZJH5iBSungvC0p3rvJJzNtJr4bFiHqx4u6vyXfXFcJiIS4O0emysKF/oqr4wHYvoNSIOkhRRFjIH5woXT9Ko3MBVOMJl28NrMfpZ9aiUJk3NLXCs2jJTcWkglj2DttS1wWDT7vUnOo20NHYqPiM8prpkuivaCC//2X7aVShb0mLhUbBbDyvcDN8fLwlphKttychDzMnP6tqYtIFDCztwjFJWvCDuaMqewzRjPrLNJr2inuqKmOL0q+HA7RYrp3BiC9NlOFJtac31ON0o71pxOBMsl6f1P4VjKkb2a5rxyPbeFvruFdomVK2KulK2c6Idx34lHI7M4sJAagssC4z0Ap653t6hZBX69tMsjpTGJ918WHY5WWgxWCvdHbeyrqDLtWtLIY5gNvaXwfaFtqCrHYpVJWhM1TItY9GFTN6hXD7VCutoSklRhPlIozELDqmCqSGtmLAYW9eujGPsVBIPcrVY88CCaahvLbmwWFIyHGnXBYxF81Q1HET13IrD0ZYOLWZMqwtW9itqu8XqOM5xu6jlOPx00jYQsTIUPRzrroISx4R6cqppSysWmp+MRkwtXZbv2DYdg4Wnnl75cVfRlULXwopOrQAcS4VPGdO7efCRSmKuGnopxHErWi4i7GiKgY6m1uIH31srwcHlA4QjraGv4ldKtk0sjDuYX0U8ZmJeDrTFVVtFaq3aRdaxgCBM/1fKY1qDO3agzi7yONHjFzxqdhz8J7/FjZeGaixsBV0pPI+aFW7wDeIxq2BMZ8KYymULrtFuMXHAUqYajHuo7hNIhrPY2fF3HOw3naY8yHwYYenCXEbbUpsSRMFgNV0pODyDFW46ysWjgq+dqdBjLgrIOJnez+NIbiYqcxP3zG1G35FtFD+pg/yQTcVlHTWcmJrkxuP0VrXA4a8kHMXnVBWlcGIQaLyzzHqIVedMlQix/eTkG/kJtRVwdO4TtSW5YHAfkURy+WSyuBFGhMwHdlomts0Zb/qy7jNU+6f0V9GV7gqV9N5fUTzA1y4zH5p4yII6vLfAyeFYQKELptC55SDbMKGdjqEg4u6KIgBJSFMG65nd5hZ6L1LNMVD0t6pwrIRDrI/j3iUp/9k7WAUyqh5+K93OpG44FhGOcslAk1EXa9GhFvoIFxtDjubICiqoi1OAQ5+uHV5+JstRUivF3XywWp5UE487VRTTN7tJcdT7EwenN6bCfkJPnqpDUDt8hH2UOu0fL1TmFMyHtkIhbd372nbKK1oOh5Vsbc7KTswSPMqDdUf0W8K5Eg96Wrkta3HGWMGQXcsh9VCwWp6kC1X64HchPnOyQ/k3aucwbUJulXSl5FwEVnrkHecxW+ZvqSoWkHOJhHG7k8FHPR2ohMkNeN79dLUS4IC6MLccu7uPAEc9BTIRUw/a5HW6+D5VFWG7VzAcJef6srJzSxkNioHCOEvEY+yh9fgoxRfa1339BAXCAWvZHGMfsYTK5HTcj77PIKjM5NaKw0tXE4v1mf4KslF2agcrO/TuWOoLZLfFQCKxbUVIVTEZjDEY9NAOlMCFW6gm9fyuHlhsz9TK+UtgyZS2SzZt/fpqoEfnoJmtqnZD0Hi+Og4wp8fUyEcexRaEMjkVi6k3+SdHy/BxMZgDqVfdqP9SDGbsA5UOCSawWD/FgdtlwRoF6WNFO6GqcDhib		-- (continuação da PARTE 1: decode base64 + embeddedAsset + GUI parent + ScreenGui + helpers L.*)
local B64CHARS = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
local B64LUT = {}
for i = 1, #B64CHARS do B64LUT[string.byte(B64CHARS, i)] = i - 1 end
local function b64decode(s)
	s = string.gsub(s, "[^%w%+/=]", "")
	local out, n = {}, 0
	for i = 1, #s, 4 do
		local a, b, c, d = string.byte(s, i, i + 3)
		local C, D = c and B64LUT[c], d and B64LUT[d]
		local v = B64LUT[a] * 262144 + B64LUT[b] * 4096 + (C or 0) * 64 + (D or 0)
		n = n + 1
		if C and D then out[n] = string.char(math.floor(v / 65536), math.floor(v / 256) % 256, v % 256)
		elseif C then out[n] = string.char(math.floor(v / 65536), math.floor(v / 256) % 256)
		else out[n] = string.char(math.floor(v / 65536)) end
	end
	return table.concat(out)
end

local function embeddedAsset(fileName, b64)
	local ok, res = pcall(function()
		if not (writefile and getcustomasset) then return nil end
		writefile(fileName, b64decode(b64))
		return getcustomasset(fileName)
	end)
	if ok and res and res ~= "" then return res end
	return nil
end

local LOGO_IMAGE = (LOGO_ID ~= "" and LOGO_ID) or embeddedAsset("StarHub_logo.jpg", IMG_B64.logo) or ""
local WAND_IMAGE = (WAND_ID ~= "" and WAND_ID) or embeddedAsset("StarHub_wand.png", IMG_B64.wand) or ""

local hui=nil
pcall(function() if type(gethui)=="function" then hui=gethui() end end)
if not hui then local pg=LP:FindFirstChildOfClass("PlayerGui"); if not pg then pcall(function() pg=LP:WaitForChild("PlayerGui",10) end) end; hui=pg end

local GN="StarHub_UI"
for _,pl in ipairs({hui}) do
	pcall(function()
		if pl then
			for _,c in ipairs(pl:GetChildren()) do
				if c.Name==GN or c.Name=="7xHub_UI" or c.Name=="CyberHub_Loader" or c.Name=="22Hub_UI" then c:Destroy() end
			end
		end
	end)
end

local SG=Instance.new("ScreenGui")
SG.Name=GN; SG.ResetOnSpawn=false; SG.ZIndexBehavior=Enum.ZIndexBehavior.Sibling; SG.IgnoreGuiInset=true; SG.DisplayOrder=999; SG.Parent=hui

-- UILIB HELPERS (StarHub_base4)
function L.New(cl,pr,pa) local o=Instance.new(cl); for k,v in pairs(pr) do o[k]=v end; if pa then o.Parent=pa end; if L.OnNew then pcall(L.OnNew,o) end; return o end
function L.Round(o,r) local c=Instance.new("UICorner"); if L.CornerOrig then L.CornerOrig[c]=r end; c.CornerRadius=UDim.new(0,math.floor(r*(L.CornerScale or 1)+0.5)); c.Parent=o; return c end
function L.Stroke(o,co,th,tr) local s=Instance.new("UIStroke"); s.ApplyStrokeMode=Enum.ApplyStrokeMode.Border; s.Color=co; s.Thickness=(L.ColorKey(co)==L.ColorKey(Th.Border)) and (L.BorderThickness or 1)*(th or 1) or (th or 1); s.Transparency=tr or 0; s.Parent=o; return s end
L.AnimSpeed=1; L.BorderThickness=1; L.CornerScale=1; L.UserScale=1; L.ColorAlias={}
function L.ColorKey(c) return math.floor(c.R*255+0.5)*65536+math.floor(c.G*255+0.5)*256+math.floor(c.B*255+0.5) end
function L.Resolve(c) return L.ColorAlias[L.ColorKey(c)] or c end
function L.Tween(o,t,pr,st,di) T:Create(o,TweenInfo.new((t or 0.18)/math.max(L.AnimSpeed or 1,0.05),st or Enum.EasingStyle.Quad,di or Enum.EasingDirection.Out),pr):Play() end
function L.Hover(b,n,h) b.MouseEnter:Connect(function() L.Tween(b,0.15,{BackgroundColor3=L.Resolve(h)}) end); b.MouseLeave:Connect(function() L.Tween(b,0.15,{BackgroundColor3=L.Resolve(n)}) end) end
function L.KeyDisp(k) if not k or k=="None" then return "None" end; local m={Zero="0",One="1",Two="2",Three="3",Four="4",Five="5",Six="6",Seven="7",Eight="8",Nine="9"}; return m[k] or k end

local function toast(m)
	local f=Instance.new("Frame")
	f.Size=UDim2.new(0,280,0,40); f.Position=UDim2.new(1,-300,1,-60)
	f.BackgroundColor3=C.Panel; f.BackgroundTransparency=0.15; f.BorderSizePixel=0; f.ZIndex=50; f.Parent=SG
	L.Round(f,10); L.Stroke(f,C.Stroke,1,0.5)
	local l=Instance.new("TextLabel")
	l.Size=UDim2.fromScale(1,1); l.BackgroundTransparency=1; l.Text="✓  "..tostring(m)
	l.TextSize=13; l.Font=Enum.Font.GothamMedium; l.TextColor3=C.Text; l.TextXAlignment=Enum.TextXAlignment.Center; l.Parent=f
	task.delay(2.2,function() if f.Parent then f:Destroy() end end)
end
local function Notify(m,fo)
	if not fo then return end
	toast(m)
	if L.PushNotification then pcall(L.PushNotification,m) end
	if L.RobloxNotify==false then return end
	pcall(function() game:GetService("StarterGui"):SetCore("SendNotification",{Title="STAR HUB",Text=tostring(m),Duration=3}) end)
end
_G.STAHub_Toast=toast
-- ===== FIM PARTE 1 =====

-- ============================================================================
-- ===== PARTE 2/22 =====
-- JANELA PRINCIPAL: gradiente, imagem central, varinha, topbar, barra de abas
-- ============================================================================
local MC,TB,TC,CA,UB,HB
do
	local N=L.New
	MC=N("Frame",{
		Name="Main",Size=UDim2.new(0,840,0,520),Position=UDim2.new(0.5,0,0.5,0),AnchorPoint=Vector2.new(0.5,0.5),
		BackgroundColor3=C.Bg,BackgroundTransparency=0.05,BorderSizePixel=0,ClipsDescendants=true
	},SG)
	L.Round(MC,16); L.Stroke(MC,C.Stroke,1.5,0.4)

	local fs=N("UIScale",{},MC)
	local function fit()
		local cm=workspace.CurrentCamera; if not cm then return end
		local vp=cm.ViewportSize
		fs.Scale=math.clamp(math.min(vp.X/(MC.Size.X.Offset+60),vp.Y/(MC.Size.Y.Offset+60)),0.45,1)*(L.UserScale or 1)
	end
	fit(); L.FitScale,L.RefitWindow=fs,fit
	pcall(function() workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(fit) end)

	local centerArt=N("ImageLabel",{
		Name="CenterArt",Size=UDim2.fromOffset(460,460),AnchorPoint=Vector2.new(0.5,0.5),
		Position=UDim2.new(0.5,0,0.5,0),BackgroundTransparency=1,
		Image=CENTER_IMAGE,ScaleType=Enum.ScaleType.Fit,ImageTransparency=0.72,ZIndex=1
	},MC)
	centerArt.Visible=(CENTER_IMAGE~="rbxassetid://0")
	L.Round(centerArt,24)

	local TABS_BOTTOM=108
	local glow=N("Frame",{
		Name="BottomGradient",Size=UDim2.new(1,0,1,0),
		BackgroundColor3=Color3.new(1,1,1),BackgroundTransparency=0.3,BorderSizePixel=0,ZIndex=0
	},MC)
	L.Round(glow,16)
	N("UIGradient",{
		Rotation=0,
		Color=ColorSequence.new({
			ColorSequenceKeypoint.new(0,C.Purple),
			ColorSequenceKeypoint.new(1,C.Pink)
		})
	},glow)
	local fade=N("Frame",{
		Name="BottomGradientFade",Size=UDim2.new(1,0,1,0),
		BackgroundColor3=C.Bg,BackgroundTransparency=0.05,BorderSizePixel=0,ZIndex=0
	},MC)
	L.Round(fade,16)
	local stopT=TABS_BOTTOM/MC.Size.Y.Offset
	N("UIGradient",{
		Rotation=90,
		Transparency=NumberSequence.new({
			NumberSequenceKeypoint.new(0,0),
			NumberSequenceKeypoint.new(stopT,0),
			NumberSequenceKeypoint.new(stopT+0.002,0.25),
			NumberSequenceKeypoint.new(0.62,0.65),
			NumberSequenceKeypoint.new(1,1)
		})
	},fade)

	local WAND_TRANSPARENCY=0.7
	local wand=N("ImageLabel",{
		Name="WandArt",Size=UDim2.fromOffset(194,300),AnchorPoint=Vector2.new(0.5,0.5),
		Position=UDim2.new(0.5,0,0.5,54),BackgroundTransparency=1,
		Image=WAND_IMAGE,ImageTransparency=WAND_TRANSPARENCY,ScaleType=Enum.ScaleType.Fit,ZIndex=1
	},MC)
	wand.Visible=(WAND_IMAGE~="")

	TB=N("Frame",{Name="TopBar",Size=UDim2.new(1,0,0,52),BackgroundColor3=C.Panel,BackgroundTransparency=0.15,BorderSizePixel=0},MC)
	L.Round(TB,16)
	local bf=N("Frame",{Size=UDim2.new(1,0,0,16),Position=UDim2.new(0,0,1,-16),BackgroundColor3=C.Panel,BackgroundTransparency=0.15,BorderSizePixel=0},TB)

	local mk=N("Frame",{Size=UDim2.new(0,36,0,36),Position=UDim2.new(0,12,0.5,-18),BackgroundColor3=Color3.fromRGB(8,8,10),ClipsDescendants=true},TB)
	L.Round(mk,10); L.Stroke(mk,C.Pink,1.5,0)
	local lg=N("ImageLabel",{Name="Logo",Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,ScaleType=Enum.ScaleType.Crop,Image=LOGO_IMAGE},mk)
	L.Round(lg,10); lg.Visible=(LOGO_IMAGE~="")

	N("TextLabel",{Name="HubTitle",Size=UDim2.new(0,140,1,0),Position=UDim2.new(0,56,0,0),BackgroundTransparency=1,Font=Enum.Font.GothamBold,TextSize=18,TextXAlignment=Enum.TextXAlignment.Left,TextColor3=C.Text,Text="STAR HUB"},TB)
	N("TextLabel",{Name="HubSubtitle",Size=UDim2.new(0,160,1,0),Position=UDim2.new(0,180,0,0),BackgroundTransparency=1,Font=Enum.Font.GothamBold,TextSize=13,TextXAlignment=Enum.TextXAlignment.Left,TextColor3=C.Pink,Text="butterfly squad"},TB)

	HB=N("TextButton",{Name="HkToggleBtn",Size=UDim2.new(0,88,0,30),Position=UDim2.new(1,-202,0.5,-15),BackgroundColor3=C.Purple,BackgroundTransparency=0.35,AutoButtonColor=false,Font=Enum.Font.GothamBold,TextSize=11,TextColor3=C.Text,Text="HOTKEYS"},TB)
	L.Round(HB,8); L.Hover(HB,C.Purple,C.Pink)

	UB=N("TextButton",{Name="UnloadBtn",Size=UDim2.new(0,84,0,30),Position=UDim2.new(1,-102,0.5,-15),BackgroundColor3=C.Pink,BackgroundTransparency=0.15,AutoButtonColor=false,Font=Enum.Font.GothamBold,TextSize=11,TextColor3=C.AccentText,Text="UNLOAD"},TB)
	L.Round(UB,8); L.Hover(UB,C.Pink,C.Purple)

	local dr,ds,sp=false,nil,nil
	TB.InputBegan:Connect(function(i)
		if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then
			dr=true; ds=i.Position; sp=MC.Position
			i.Changed:Connect(function() if i.UserInputState==Enum.UserInputState.End then dr=false end end)
		end
	end)
	U.InputChanged:Connect(function(i)
		if dr and (i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch) then
			local d=i.Position-ds
			MC.Position=UDim2.new(sp.X.Scale,sp.X.Offset+d.X,sp.Y.Scale,sp.Y.Offset+d.Y)
		end
	end)

	local TBAR=N("Frame",{Name="TabBar",Size=UDim2.new(1,-24,0,44),Position=UDim2.new(0,12,0,58),BackgroundColor3=C.Panel,BackgroundTransparency=0.12,BorderSizePixel=0},MC)
	L.Round(TBAR,22); L.Stroke(TBAR,C.Stroke,1,0.45)

	TC=N("ScrollingFrame",{Name="TabsContainer",Size=UDim2.new(1,-56,1,0),Position=UDim2.new(0,0,0,0),BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=0,ScrollBarImageColor3=C.Purple,CanvasSize=UDim2.new(),AutomaticCanvasSize=Enum.AutomaticSize.X,ScrollingDirection=Enum.ScrollingDirection.X},TBAR)
	N("UIListLayout",{FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,Padding=UDim.new(0,6),SortOrder=Enum.SortOrder.LayoutOrder},TC)
	N("UIPadding",{PaddingTop=UDim.new(0,6),PaddingBottom=UDim.new(0,6),PaddingLeft=UDim.new(0,8),PaddingRight=UDim.new(0,8)},TC)

	N("Frame",{Name="SearchDivider",Size=UDim2.new(0,1,0,20),Position=UDim2.new(1,-50,0.5,-10),BackgroundColor3=C.Stroke,BackgroundTransparency=0.65,BorderSizePixel=0},TBAR)
	local SB=N("TextButton",{Name="SearchButton",Size=UDim2.new(0,34,0,34),Position=UDim2.new(1,-40,0.5,-17),BackgroundColor3=C.Card,BackgroundTransparency=0.2,AutoButtonColor=false,Text=""},TBAR)
	L.Round(SB,17); L.Stroke(SB,C.Stroke,1,0.6); L.Hover(SB,C.Card,C.Purple)
	local mag=N("Frame",{Name="MagnifierIcon",Size=UDim2.new(0,18,0,18),Position=UDim2.new(0.5,-9,0.5,-9),BackgroundTransparency=1},SB)
	local ring=N("Frame",{Name="Ring",Size=UDim2.new(0,11,0,11),Position=UDim2.new(0,2,0,2),BackgroundTransparency=1},mag)
	L.Round(ring,6); L.Stroke(ring,C.Text,2,0)
	local handle=N("Frame",{Name="Handle",Size=UDim2.new(0,6,0,2),AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(0,15,0,15),Rotation=45,BackgroundColor3=C.Text,BorderSizePixel=0},mag)
	L.Round(handle,1)
	L.SearchButton=SB

	CA=N("Frame",{Name="ContentArea",Size=UDim2.new(1,0,1,-108),Position=UDim2.new(0,0,0,108),BackgroundTransparency=1,ClipsDescendants=true},MC)

	local ch=N("Frame",{Name="ProfileChip",Size=UDim2.new(0,160,0,40),Position=UDim2.new(1,-370,0.5,-20),BackgroundColor3=C.Card,BackgroundTransparency=0.35,BorderSizePixel=0},TB)
	L.Round(ch,10)
	local av=N("ImageLabel",{Size=UDim2.new(0,28,0,28),Position=UDim2.new(0,8,0.5,-14),BackgroundColor3=C.Card},ch)
	L.Round(av,14)
	task.spawn(function() pcall(function() local co,re=P:GetUserThumbnailAsync(LP.UserId,Enum.ThumbnailType.HeadShot,Enum.ThumbnailSize.Size100x100); if re then av.Image=co end end) end)
	N("TextLabel",{Size=UDim2.new(1,-46,0,16),Position=UDim2.new(0,42,0,5),BackgroundTransparency=1,Font=Enum.Font.GothamBold,TextSize=12,TextColor3=C.Text,TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd,Text=LP.DisplayName},ch)
	N("TextLabel",{Size=UDim2.new(1,-46,0,14),Position=UDim2.new(0,42,0,21),BackgroundTransparency=1,Font=Enum.Font.GothamMedium,TextSize=11,TextColor3=C.Muted,TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd,Text="@"..LP.Name},ch)
end
-- ===== FIM PARTE 2 =====

-- ============================================================================
-- ===== PARTE 3/22 =====
-- JANELA DE HOTKEYS + SISTEMA DE SETTINGS (Save/Load keybinds + Auto Load)
-- ============================================================================
local HC
do
	local N=L.New
	HC=N("Frame",{Name="HotkeysUI",Size=UDim2.new(0,300,0,380),Position=UDim2.new(0,24,0.5,0),AnchorPoint=Vector2.new(0,0.5),BackgroundTransparency=1,Visible=false},SG)
	local hd=N("Frame",{Size=UDim2.new(0,0,0,30),AutomaticSize=Enum.AutomaticSize.X,BackgroundColor3=C.Panel},HC)
	L.Round(hd,15); L.Stroke(hd,C.Stroke,1,0.5); N("UIPadding",{PaddingLeft=UDim.new(0,14),PaddingRight=UDim.new(0,38)},hd)
	N("TextLabel",{AutomaticSize=Enum.AutomaticSize.X,Size=UDim2.new(0,0,1,0),BackgroundTransparency=1,Font=Enum.Font.GothamBold,TextSize=12,TextColor3=C.Text,Text="Hotkeys"},hd)
	local cb=N("TextButton",{Size=UDim2.new(0,22,0,22),Position=UDim2.new(1,10,0.5,-11),BackgroundTransparency=1,Font=Enum.Font.GothamBold,TextSize=12,TextColor3=C.Muted,Text="X"},hd)
	local hs=N("ScrollingFrame",{Position=UDim2.new(0,0,0,38),Size=UDim2.new(1,0,1,-38),BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=2,ScrollBarImageColor3=C.Purple,CanvasSize=UDim2.new(),AutomaticCanvasSize=Enum.AutomaticSize.Y},HC)
	N("UIListLayout",{Padding=UDim.new(0,6),SortOrder=Enum.SortOrder.LayoutOrder},hs)

	local dr,ds,sp=false,nil,nil
	hd.InputBegan:Connect(function(i)
		if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then
			dr=true; ds=i.Position; sp=HC.Position
			i.Changed:Connect(function() if i.UserInputState==Enum.UserInputState.End then dr=false end end)
		end
	end)
	U.InputChanged:Connect(function(i)
		if dr and (i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch) then
			local d=i.Position-ds
			HC.Position=UDim2.new(sp.X.Scale,sp.X.Offset+d.X,sp.Y.Scale,sp.Y.Offset+d.Y)
		end
	end)

	local function setHk(sh)
		if sh then
			HC.Position=UDim2.new(0,4,0.5,0); HC.Visible=true
			L.Tween(HC,0.3,{Position=UDim2.new(0,24,0.5,0)},Enum.EasingStyle.Quint)
		else
			HC.Visible=false
		end
		MS.HotkeysWindowVisible=sh
		if _G.SaveSettings then _G.SaveSettings() end
	end
	cb.MouseButton1Click:Connect(function() setHk(false) end)
	L.SetHotkeysWindow=setHk
	HB.MouseButton1Click:Connect(function() setHk(not HC.Visible) end)

	local function pill(pa,tx,bg,fg,px,ws)
		local bx=N("Frame",{Size=UDim2.new(0,0,0,26),AutomaticSize=Enum.AutomaticSize.X,BackgroundColor3=bg},pa)
		L.Round(bx,13)
		if ws then L.Stroke(bx,C.Stroke,1,0.5) end
		N("UIPadding",{PaddingLeft=UDim.new(0,px),PaddingRight=UDim.new(0,px)},bx)
		local lb=N("TextLabel",{AutomaticSize=Enum.AutomaticSize.X,Size=UDim2.new(0,0,1,0),BackgroundTransparency=1,Font=Enum.Font.GothamBold,TextSize=11,TextColor3=fg,Text=tx,TextWrapped=false},bx)
		return bx,lb
	end

	L.RefreshHotkeysLayout=function()
		for _,c in ipairs(hs:GetChildren()) do if c:IsA("Frame") then c:Destroy() end end
		L.HotkeysItems={}; MS.HotkeysVisible=MS.HotkeysVisible or {}
		local ls={}
		for kn,dt in pairs(L.BindsRegistry) do
			local k=MS[kn]
			if k and k~="None" and MS.HotkeysVisible[kn]~=false then table.insert(ls,{kn,dt,k}) end
		end
		table.sort(ls,function(a,b) return a[2].Name<b[2].Name end)
		for id,e in ipairs(ls) do
			local rw=N("Frame",{Size=UDim2.new(0,0,0,26),AutomaticSize=Enum.AutomaticSize.X,BackgroundTransparency=1,LayoutOrder=id},hs)
			N("UIListLayout",{FillDirection=Enum.FillDirection.Horizontal,SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,6),VerticalAlignment=Enum.VerticalAlignment.Center},rw)
			local kb,kl=pill(rw,L.KeyDisp(e[3]),C.Pink,C.AccentText,10,false); kb.LayoutOrder=1
			local nb,nl=pill(rw,e[2].Name,C.Panel,C.Text,12,true); nb.LayoutOrder=2
			L.HotkeysItems[e[1]]={Row=rw,KeyLbl=kl,NameLbl=nl,NameBox=nb,On=false,Data=e[2]}
		end
	end

	task.spawn(function()
		while not SU do
			task.wait(0.25)
			if HC.Visible then
				for kn,it in pairs(L.HotkeysItems) do
					local on=L.ActiveStates[kn] and true or false
					if it.On~=on then
						it.On=on
						L.Tween(it.NameBox,0.15,{BackgroundColor3=on and C.Pink or C.Panel})
						L.Tween(it.NameLbl,0.15,{TextColor3=on and C.AccentText or C.Text})
					end
				end
			end
		end
	end)
end

-- Sistema de Settings: salva MS (keybinds, holds, visibilidade de hotkeys, etc.)
local SF="StarHub_Settings.json"
local function SaveSettings() if writefile then pcall(function() writefile(SF,H:JSONEncode(MS)) end) end end
_G.SaveSettings=SaveSettings
local function LoadSettings()
	if readfile and isfile and isfile(SF) then
		local s,d=pcall(function() return H:JSONDecode(readfile(SF)) end)
		if s and type(d)=="table" then for k,v in pairs(d) do MS[k]=v end end
	end
end
LoadSettings()

-- Configs nomeadas (keybinds) + Auto Load
local CFG_FILE="StarHub_Configs.json"
local CFG_STORE={configs={},autoLoad=nil}
if readfile and isfile and isfile(CFG_FILE) then
	local ok,d=pcall(function() return H:JSONDecode(readfile(CFG_FILE)) end)
	if ok and type(d)=="table" then
		if type(d.configs)=="table" then CFG_STORE.configs=d.configs end
		if type(d.autoLoad)=="string" then CFG_STORE.autoLoad=d.autoLoad end
	end
end
local function SaveCfgFile()
	if writefile then pcall(function() writefile(CFG_FILE,H:JSONEncode(CFG_STORE)) end) end
end
local function SnapshotBinds()
	local out={}
	for k,v in pairs(MS) do
		if type(k)=="string" and (k:sub(1,4)=="Bind" or k:sub(-5)=="_Hold" or k=="HotkeysVisible" or k=="HotkeysWindowVisible" or k=="BindMenuKey") then
			out[k]=v
		end
	end
	return out
end
local function ApplyBinds(tbl)
	for k in pairs(MS) do
		if type(k)=="string" and (k:sub(1,4)=="Bind" or k:sub(-5)=="_Hold" or k=="HotkeysVisible") then MS[k]=nil end
	end
	if type(tbl)=="table" then for k,v in pairs(tbl) do MS[k]=v end end
	for key in pairs(L.BindChips) do pcall(L.RefreshChip,key) end
	for _,f in pairs(L.BindRefreshers) do pcall(f) end
	pcall(L.RefreshHotkeysLayout)
	SaveSettings()
end
L.CfgStore=CFG_STORE; L.SaveCfgFile=SaveCfgFile; L.SnapshotBinds=SnapshotBinds; L.ApplyBinds=ApplyBinds
-- ===== FIM PARTE 3 =====-- ============================================================================
-- ===== PARTE 4/22 =====
-- BIBLIOTECA DE CONTROLES (L.* adaptada do 22 Hub para o layout StarHub)
-- ============================================================================
local IB=false
function L.MenuKeyMatch(i)
	if IB then return false end
	local mk=MS.BindMenuKey; if mk==nil or mk=="None" then mk="RightControl" end
	if i.KeyCode.Name~=mk then return false end
	if mk~="RightControl" and U:GetFocusedTextBox() then return false end
	return true
end

local Tg={}; L.GearExtras={}; L.BindChips={}; L.BindChipAlways={}; L.BindHandlers={}
function L.UpdateToggleState(n,s) if Tg[n] then Tg[n](s) end end
function L.RefreshChip(k)
	local ch=L.BindChips[k]; if not ch then return end
	local v=MS[k]
	if L.BindChipAlways[k] then ch.Text=(v and v~="None") and L.KeyDisp(v) or "Set key"; ch.Visible=true
	elseif v and v~="None" then ch.Text=L.KeyDisp(v); ch.Visible=true else ch.Visible=false end
end

-- Dispatcher global de binds
do
	local function ik(i)
		if i.UserInputType==Enum.UserInputType.Keyboard then return i.KeyCode.Name end
		local n=i.UserInputType.Name
		if string.find(n,"MouseButton") and n~="MouseButton1" then
			local m={MouseButton2="MB2",MouseButton3="MB3",MouseButton4="MB4",MouseButton5="MB5",MouseButton6="MB6",MouseButton7="MB7"}
			return m[n] or n:gsub("MouseButton","MB")
		end
		return nil
	end
	U.InputBegan:Connect(function(i,gp)
		if not _G.HUB_INJECTED or SU or gp or IB then return end
		local k=ik(i); if not k then return end
		for ky,h in pairs(L.BindHandlers) do if h.press and MS[ky]==k then h.press() end end
	end)
	U.InputEnded:Connect(function(i)
		if SU or IB then return end
		local k=ik(i); if not k then return end
		for ky,h in pairs(L.BindHandlers) do if h.release and MS[ky]==k then h.release() end end
	end)
end

-- Layout helpers
function L.CreateColumns(pg)
	local N=L.New
	local hd=N("Frame",{Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1},pg)
	N("UIListLayout",{FillDirection=Enum.FillDirection.Horizontal,Padding=UDim.new(0,12),SortOrder=Enum.SortOrder.LayoutOrder,VerticalAlignment=Enum.VerticalAlignment.Top},hd)
	local function col(n)
		local c=N("Frame",{Name=n,Size=UDim2.new(0.5,-6,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1},hd)
		N("UIListLayout",{Padding=UDim.new(0,8),SortOrder=Enum.SortOrder.LayoutOrder},c); return c
	end
	return col("LeftCol"),col("RightCol")
end

function L.AddSection(pg,tx)
	local l=L.New("TextLabel",{Size=UDim2.new(1,0,0,28),BackgroundTransparency=1,Font=Enum.Font.GothamBold,TextSize=11,TextColor3=C.Pink,Text=string.upper(tx),TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Bottom},pg)
	L.New("UIPadding",{PaddingLeft=UDim.new(0,4),PaddingBottom=UDim.new(0,3)},l); return l
end

local function newRow(pg,h) local r=L.New("Frame",{Size=UDim2.new(1,0,0,h or 40),BackgroundColor3=C.Card},pg); L.Round(r,10); L.Stroke(r,C.Stroke,1,0.5); return r end
local function rowLabel(r,tx,rr) return L.New("TextLabel",{Size=UDim2.new(1,-(rr or 80),1,0),Position=UDim2.new(0,14,0,0),BackgroundTransparency=1,Font=Enum.Font.GothamMedium,TextSize=13,TextColor3=C.Text,Text=tx,TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd},r) end
local function addGearChip(r,k,t,o,al)
	local N=L.New
	local ch=N("TextButton",{Size=UDim2.new(0,0,0,22),AutomaticSize=Enum.AutomaticSize.X,AnchorPoint=Vector2.new(1,0.5),BackgroundColor3=C.Panel,AutoButtonColor=false,Font=Enum.Font.GothamBold,TextSize=10,TextColor3=C.Muted,Text="",Visible=false},r)
	ch.Position=o.chipPos; L.Round(ch,7); N("UIPadding",{PaddingLeft=UDim.new(0,9),PaddingRight=UDim.new(0,9)},ch)
	L.BindChips[k]=ch; L.BindChipAlways[k]=al and true or false; L.RefreshChip(k)
	local gr=N("TextButton",{Size=UDim2.new(0,24,0,24),Position=o.gearPos,BackgroundTransparency=1,Font=Enum.Font.GothamBold,TextSize=15,TextColor3=C.Muted,Text="⚙"},r)
	local function op() L.OpenGear(k,t,o.gearOpts) end
	ch.MouseButton1Click:Connect(op); gr.MouseButton1Click:Connect(op)
	gr.MouseEnter:Connect(function() gr.TextColor3=C.Text end); gr.MouseLeave:Connect(function() gr.TextColor3=C.Muted end)
end
L.ControlCount={}
local function tabNameOf(inst) local p=inst; while p do local n=p.Name; if type(n)=="string" and n:sub(-5)=="_Page" then return n:sub(1,-6) end; p=p.Parent end; return "Global" end
L.Entries={}; L.EntryById={}; local EC={}
function L.Index(k,p,l,r,e)
	local t=tabNameOf(p); l=tostring(l); local b=t.."|"..l; local n=(EC[b] or 0)+1; EC[b]=n
	local en={id=n==1 and b or (b.."#"..n),kind=k,tab=t,label=l,row=r}
	if type(e)=="table" then for kk,v in pairs(e) do en[kk]=v end end
	L.Entries[#L.Entries+1]=en; L.EntryById[en.id]=en; if L.OnIndex then pcall(L.OnIndex,en) end; return en
end
function L.NoteUsed(e) if e and L.OnUsed then pcall(L.OnUsed,e) end end
function L.RegisterControl(k,p,l,c)
	if L.SuppressRegister or L.ControlsLocked then return end
	local t=tabNameOf(p); local b=t.."|"..tostring(l); local n=(L.ControlCount[b] or 0)+1; L.ControlCount[b]=n
	c.kind,c.label,c.tab=k,tostring(l),t; c.id=n==1 and b or (b.."#"..n); table.insert(L.Controls,c)
end

function L.AddToggle(p,tx,dv,cb,bk)
	local N=L.New; local st=dv and true or false; local r=newRow(p,40)
	local ht=N("TextButton",{Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,Text="",AutoButtonColor=false},r)
	rowLabel(r,tx,bk and 220 or 80)
	local sw=N("Frame",{Size=UDim2.new(0,38,0,22),Position=UDim2.new(1,-52,0.5,-11),BackgroundColor3=st and C.Purple or C.Off},r); L.Round(sw,11)
	local kn=N("Frame",{Size=UDim2.new(0,16,0,16),Position=st and UDim2.new(0,19,0.5,-8) or UDim2.new(0,3,0.5,-8),BackgroundColor3=Color3.new(1,1,1)},sw); L.Round(kn,8)
	local er
	local function FT(fs)
		if fs~=nil then st=fs else st=not st end
		if fs==nil and er then L.NoteUsed(er) end
		if bk then L.ActiveStates[bk]=st end
		L.Tween(sw,0.18,{BackgroundColor3=st and C.Purple or C.Off})
		L.Tween(kn,0.18,{Position=st and UDim2.new(0,19,0.5,-8) or UDim2.new(0,3,0.5,-8)})
		cb(st)
	end
	ht.MouseButton1Click:Connect(function() FT() end); Tg[tx]=FT
	local c={default=st,get=function() return st end,set=function(v) v=v and true or false; if v~=st then FT(v) end end,setSilent=function(v) st=v and true or false; if bk then L.ActiveStates[bk]=st end; sw.BackgroundColor3=st and C.Purple or C.Off; kn.Position=st and UDim2.new(0,19,0.5,-8) or UDim2.new(0,3,0.5,-8) end}
	L.RegisterControl("toggle",p,tx,c); er=L.Index("toggle",p,tx,r,{ctl=c,bind=bk})
	if bk then
		L.BindsRegistry[bk]={Name=tx,IsToggle=true}
		addGearChip(r,bk,tx,{chipPos=UDim2.new(1,-92,0.5,0),gearPos=UDim2.new(1,-86,0.5,-12)},false)
		L.BindHandlers[bk]={press=function() if MS[bk.."_Hold"] then FT(true) else FT() end end,release=function() if MS[bk.."_Hold"] then FT(false) end end}
	end
	return r,c
end

function L.AddSlider(p,tx,mn,mx,dv,cb)
	local N=L.New; local r=newRow(p,54)
	N("TextLabel",{Size=UDim2.new(1,-100,0,18),Position=UDim2.new(0,14,0,9),BackgroundTransparency=1,Font=Enum.Font.GothamMedium,TextSize=13,TextColor3=C.Text,Text=tx,TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd},r)
	local vL=N("TextLabel",{Size=UDim2.new(0,72,0,18),Position=UDim2.new(1,-86,0,9),BackgroundTransparency=1,Font=Enum.Font.GothamBold,TextSize=12,TextColor3=C.Text,Text=tostring(dv),TextXAlignment=Enum.TextXAlignment.Right},r)
	local p0=math.clamp((dv-mn)/(mx-mn),0,1)
	local tr=N("Frame",{Size=UDim2.new(1,-28,0,5),Position=UDim2.new(0,14,0,36),BackgroundColor3=C.Off},r); L.Round(tr,3)
	local fl=N("Frame",{Size=UDim2.new(p0,0,1,0),BackgroundColor3=C.Purple},tr); L.Round(fl,3)
	local kn=N("Frame",{Size=UDim2.new(0,14,0,14),AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(p0,0,0.5,0),BackgroundColor3=Color3.new(1,1,1),ZIndex=2},tr); L.Round(kn,7); L.Stroke(kn,C.Pink,2)
	local ht=N("TextButton",{Size=UDim2.new(1,0,0,26),Position=UDim2.new(0,0,0.5,-13),BackgroundTransparency=1,Text="",AutoButtonColor=false,ZIndex=3},tr)
	local er,lv,cur=nil,nil,dv
	local function SFX(x)
		local pc=math.clamp((x-tr.AbsolutePosition.X)/math.max(tr.AbsoluteSize.X,1),0,1)
		fl.Size=UDim2.new(pc,0,1,0); kn.Position=UDim2.new(pc,0,0.5,0)
		local vl=math.floor(mn+pc*(mx-mn)+0.5)
		if vl~=lv then lv=vl; cur=vl; vL.Text=tostring(vl); if er then L.NoteUsed(er) end; cb(vl) end
	end
	ht.InputBegan:Connect(function(i)
		if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then
			SFX(i.Position.X)
			local c; c=U.InputChanged:Connect(function(m) if m.UserInputType==Enum.UserInputType.MouseMovement or m.UserInputType==Enum.UserInputType.Touch then SFX(m.Position.X) end end)
			i.Changed:Connect(function() if i.UserInputState==Enum.UserInputState.End then c:Disconnect() end end)
		end
	end)
	local function PV(v) local pc=math.clamp((v-mn)/(mx-mn),0,1); fl.Size=UDim2.new(pc,0,1,0); kn.Position=UDim2.new(pc,0,0.5,0); vL.Text=tostring(v) end
	local c={default=dv,min=mn,max=mx,get=function() return cur end,set=function(v) v=math.clamp(math.floor((tonumber(v) or mn)+0.5),mn,mx); PV(v); if v~=cur then cur=v; lv=v; cb(v) end end,setSilent=function(v) v=math.clamp(tonumber(v) or mn,mn,mx); cur,lv=v,v; PV(v) end}
	L.RegisterControl("slider",p,tx,c); er=L.Index("slider",p,tx,r,{ctl=c}); return r,c
end

function L.AddKeybindRowOnly(p,tx,skn,cbp)
	L.BindsRegistry[skn]={Name=tx,IsToggle=false}
	local r=newRow(p,40); rowLabel(r,tx,170)
	addGearChip(r,skn,tx,{chipPos=UDim2.new(1,-46,0.5,0),gearPos=UDim2.new(1,-38,0.5,-12),gearOpts={noMode=true}},true)
	local en=L.Index("keybind",p,tx,r,{bind=skn,run=cbp})
	if cbp then L.BindHandlers[skn]={press=function() L.NoteUsed(en); L.ActiveStates[skn]=true; task.delay(0.5,function() L.ActiveStates[skn]=false end); cbp() end} end
	return r
end

function L.AddButton(p,tx,cb)
	local b=L.New("TextButton",{Size=UDim2.new(1,0,0,40),BackgroundColor3=C.Card,AutoButtonColor=false,Font=Enum.Font.GothamMedium,TextSize=13,TextColor3=C.Text,Text=tx},p)
	L.Round(b,10); L.Stroke(b,C.Stroke,1,0.5); L.Hover(b,C.Card,C.Purple)
	b.MouseButton1Down:Connect(function() L.Tween(b,0.08,{BackgroundColor3=C.Panel}) end)
	local en=L.Index("button",p,tx,b,{run=cb})
	b.MouseButton1Click:Connect(function() L.NoteUsed(en); return cb() end); return b
end

function L.AddDropdownList(p,tx,op,dv,cb)
	local N=L.New; local r=newRow(p,40); rowLabel(r,tx,160); local er
	local bt=N("TextButton",{Size=UDim2.new(0,132,0,28),AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-12,0.5,0),BackgroundColor3=C.Panel,AutoButtonColor=false,Font=Enum.Font.GothamMedium,TextSize=12,TextColor3=C.Text,Text=tostring(dv),TextTruncate=Enum.TextTruncate.AtEnd},r)
	L.Round(bt,8); N("UIPadding",{PaddingLeft=UDim.new(0,8),PaddingRight=UDim.new(0,8)},bt); L.Hover(bt,C.Panel,C.Purple)
	bt.MouseButton1Click:Connect(function()
		local old=SG:FindFirstChild("TempDropdownList"); if old then old:Destroy() end
		local hd=N("TextButton",{Name="TempDropdownList",Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,AutoButtonColor=false,Text="",ZIndex=100},SG)
		hd.MouseButton1Click:Connect(function() hd:Destroy() end)
		local opts=type(op)=="table" and op or {}
		local w=math.max(bt.AbsoluteSize.X,160); local h=math.min(#opts*30+8,210)
		local x=bt.AbsolutePosition.X+bt.AbsoluteSize.X-w; local y=bt.AbsolutePosition.Y+bt.AbsoluteSize.Y+6
		local cam=workspace.CurrentCamera; if cam and y+h>cam.ViewportSize.Y-10 then y=bt.AbsolutePosition.Y-h-6 end
		local ls=N("ScrollingFrame",{Size=UDim2.new(0,w,0,0),Position=UDim2.new(0,x,0,y),BackgroundColor3=C.Bg,BorderSizePixel=0,ScrollBarThickness=2,ScrollBarImageColor3=C.Off,CanvasSize=UDim2.new(),AutomaticCanvasSize=Enum.AutomaticSize.Y,ZIndex=101},hd)
		L.Round(ls,10); L.Stroke(ls,C.Stroke,1)
		N("UIListLayout",{SortOrder=Enum.SortOrder.LayoutOrder},ls)
		N("UIPadding",{PaddingTop=UDim.new(0,4),PaddingBottom=UDim.new(0,4),PaddingLeft=UDim.new(0,4),PaddingRight=UDim.new(0,4)},ls)
		L.Tween(ls,0.15,{Size=UDim2.new(0,w,0,h)})
		for _,o in ipairs(opts) do
			local sel=(tostring(o)==bt.Text)
			local ob=N("TextButton",{Size=UDim2.new(1,0,0,30),BackgroundColor3=C.Card,BackgroundTransparency=1,AutoButtonColor=false,Font=sel and Enum.Font.GothamBold or Enum.Font.GothamMedium,TextSize=12,TextColor3=C.Text,Text=tostring(o),TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd,ZIndex=102},ls)
			L.Round(ob,7); N("UIPadding",{PaddingLeft=UDim.new(0,8),PaddingRight=UDim.new(0,8)},ob)
			ob.MouseEnter:Connect(function() ob.BackgroundTransparency=0 end); ob.MouseLeave:Connect(function() ob.BackgroundTransparency=1 end)
			ob.MouseButton1Click:Connect(function() bt.Text=tostring(o); hd:Destroy(); if er then L.NoteUsed(er) end; cb(o) end)
		end
	end)
	local c={default=tostring(dv),get=function() return bt.Text end,set=function(v) v=tostring(v); if v==bt.Text then return end; local raw=v; if type(op)=="table" then local f=false; for _,o in ipairs(op) do if tostring(o)==v then f=true; raw=o; break end end; if not f then return end end; bt.Text=v; cb(raw) end,setSilent=function(v) bt.Text=tostring(v) end}
	L.RegisterControl("dropdown",p,tx,c); er=L.Index("dropdown",p,tx,r,{ctl=c,options=op}); return r,c
end

function L.AddTextBox(p,tx,pl,cb)
	local N=L.New; local r=newRow(p,40); rowLabel(r,tx,140)
	local bx=N("TextBox",{Size=UDim2.new(0,108,0,28),AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-12,0.5,0),BackgroundColor3=C.Panel,Font=Enum.Font.GothamMedium,TextSize=12,TextColor3=C.Text,PlaceholderText=pl,PlaceholderColor3=C.Muted,Text="",ClearTextOnFocus=false},r)
	L.Round(bx,8); local st=L.Stroke(bx,C.Stroke,1,1)
	N("UIPadding",{PaddingLeft=UDim.new(0,8),PaddingRight=UDim.new(0,8)},bx)
	bx.Focused:Connect(function() L.Tween(st,0.15,{Transparency=0,Color=C.Pink}) end)
	bx.FocusLost:Connect(function() L.Tween(st,0.15,{Transparency=1,Color=C.Stroke}); cb(bx.Text) end)
	local c={default="",place=pl,get=function() return bx.Text end,set=function(v) bx.Text=tostring(v); cb(bx.Text) end,setSilent=function(v) bx.Text=tostring(v) end}
	L.RegisterControl("textbox",p,tx,c); L.Index("textbox",p,tx,r,{ctl=c}); return r,c
end
-- ===== FIM PARTE 4 =====

-- ============================================================================
-- ===== PARTE 5/22 =====
-- SISTEMA DE ABAS + SwitchTab + CreateTab (barra horizontal rolável)
-- ============================================================================
local ATB,AP=nil,nil
local function SwitchTab(tb,pg)
	if ATB==tb then return end
	if ATB then L.Tween(ATB,0.18,{BackgroundTransparency=1}); L.Tween(ATB.Title,0.18,{TextColor3=C.Muted}) end
	L.Tween(tb,0.18,{BackgroundColor3=C.Purple,BackgroundTransparency=0}); L.Tween(tb.Title,0.18,{TextColor3=C.AccentText})
	ATB=tb; if AP and AP~=pg then AP.Visible=false end; AP=pg
	pg.Position=UDim2.new(0,0,0,10); pg.Visible=true
	L.Tween(pg,0.25,{Position=UDim2.new(0,0,0,0)},Enum.EasingStyle.Quint)
end
L.SwitchTab=SwitchTab

function L.CreateTab(tn)
	local N=L.New
	local tb=N("TextButton",{Name=tn,Size=UDim2.new(0,0,0,32),AutomaticSize=Enum.AutomaticSize.X,BackgroundColor3=C.Purple,BackgroundTransparency=1,AutoButtonColor=false,Text=""},TC)
	L.Round(tb,16)
	N("UIPadding",{PaddingRight=UDim.new(0,12)},tb)
	N("TextLabel",{Name="Title",Size=UDim2.new(0,0,1,0),AutomaticSize=Enum.AutomaticSize.X,Position=UDim2.new(0,38,0,0),BackgroundTransparency=1,Font=Enum.Font.GothamMedium,TextSize=13,TextColor3=C.Muted,Text=tn,TextXAlignment=Enum.TextXAlignment.Left},tb)
	local bd=N("Frame",{Name="Badge",Size=UDim2.new(0,22,0,22),Position=UDim2.new(0,8,0.5,-11),BackgroundColor3=C.Panel},tb); L.Round(bd,11)
	N("TextLabel",{Name="Mono",Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,Font=Enum.Font.GothamBold,TextSize=11,TextColor3=C.Muted,Text=string.upper(string.sub(tn,1,1))},bd)
	tb.MouseEnter:Connect(function() if ATB~=tb then tb.BackgroundColor3=C.Card; tb.BackgroundTransparency=0 end end)
	tb.MouseLeave:Connect(function() if ATB~=tb then tb.BackgroundTransparency=1 end end)
	local pg=N("Frame",{Name=tn.."_Page",Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,Visible=false},CA)
	local sc=N("ScrollingFrame",{Name="ScrollArea",Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=3,ScrollBarImageColor3=C.Off,CanvasSize=UDim2.new(),AutomaticCanvasSize=Enum.AutomaticSize.Y,ScrollingDirection=Enum.ScrollingDirection.Y},pg)
	N("UIListLayout",{Padding=UDim.new(0,8),SortOrder=Enum.SortOrder.LayoutOrder},sc)
	N("UIPadding",{PaddingTop=UDim.new(0,8),PaddingBottom=UDim.new(0,14),PaddingLeft=UDim.new(0,12),PaddingRight=UDim.new(0,14)},sc)
	tb.MouseButton1Click:Connect(function() SwitchTab(tb,pg) end)
	return tb,pg,sc
end

-- Cria as abas (nomes abreviados, conforme pedido)
local tHome, cHome, pHome = L.CreateTab("Home")
local tCombat, cCombat, pCombat = L.CreateTab("Combat")
local tMove, cMove, pMove = L.CreateTab("Movement")
local tVis, cVis, pVis = L.CreateTab("Visuals")
local tMisc, cMisc, pMisc = L.CreateTab("Misc")
local tSet, cSet, pSet = L.CreateTab("Settings")
-- ===== FIM PARTE 5 =====

-- ============================================================================
-- ===== PARTE 6/22 =====
-- ABA HOME (welcome card + stats ao vivo + Game info + Quick guide + Copy Server ID)
-- ============================================================================
do
	local New = L.New

	-- Welcome card
	local hero = New("Frame", {Size = UDim2.new(1, 0, 0, 136), BackgroundColor3 = C.Purple}, pHome)
	L.Round(hero, 14)
	New("UIGradient", {Rotation = 35, Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.fromRGB(176, 176, 190))}, hero)

	New("TextLabel", {
		Size = UDim2.new(1, -150, 0, 14), Position = UDim2.new(0, 24, 0, 20), BackgroundTransparency = 1,
		Font = Enum.Font.GothamBold, TextSize = 11, TextColor3 = C.AccentText, TextTransparency = 0.35,
		TextXAlignment = Enum.TextXAlignment.Left, Text = "STAR HUB  /  BUTTERFLY SQUAD",
	}, hero)
	New("TextLabel", {
		Size = UDim2.new(1, -150, 0, 30), Position = UDim2.new(0, 24, 0, 38), BackgroundTransparency = 1,
		Font = Enum.Font.GothamBold, TextSize = 24, TextColor3 = C.AccentText,
		TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
		Text = "Welcome back, " .. LP.DisplayName,
	}, hero)
	New("TextLabel", {
		Size = UDim2.new(1, -150, 0, 44), Position = UDim2.new(0, 24, 0, 74), BackgroundTransparency = 1,
		Font = Enum.Font.GothamMedium, TextSize = 12, TextColor3 = C.AccentText, TextTransparency = 0.2,
		TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top, TextWrapped = true,
		Text = "You're all set, everything is loaded. Pick a tab above and switch on what you need. If the window gets in the way, RightControl hides it.",
	}, hero)

	local heroAv = New("ImageLabel", {
		Size = UDim2.new(0, 76, 0, 76), Position = UDim2.new(1, -100, 0.5, -38), BackgroundColor3 = Color3.fromRGB(40, 40, 44),
	}, hero)
	L.Round(heroAv, 38)
	L.Stroke(heroAv, Color3.new(1, 1, 1), 2, 0.75)
	task.spawn(function()
		pcall(function()
			local content, ready = P:GetUserThumbnailAsync(LP.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size150x150)
			if ready then heroAv.Image = content end
		end)
	end)

	-- Stats ao vivo
	local statsRow = New("Frame", {Size = UDim2.new(1, 0, 0, 76), BackgroundTransparency = 1}, pHome)
	New("UIListLayout", {FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 10), SortOrder = Enum.SortOrder.LayoutOrder}, statsRow)

	local function statCard(name, order)
		local c = New("Frame", {Size = UDim2.new(0.25, -8, 1, 0), BackgroundColor3 = C.Card, LayoutOrder = order}, statsRow)
		L.Round(c, 12); L.Stroke(c, C.Stroke, 1, 0.5)
		New("TextLabel", {
			Size = UDim2.new(1, -28, 0, 14), Position = UDim2.new(0, 14, 0, 14), BackgroundTransparency = 1,
			Font = Enum.Font.GothamMedium, TextSize = 11, TextColor3 = C.Muted,
			TextXAlignment = Enum.TextXAlignment.Left, Text = name,
		}, c)
		return New("TextLabel", {
			Size = UDim2.new(1, -28, 0, 26), Position = UDim2.new(0, 14, 0, 34), BackgroundTransparency = 1,
			Font = Enum.Font.GothamBold, TextSize = 21, TextColor3 = C.Text,
			TextXAlignment = Enum.TextXAlignment.Left, Text = "-",
		}, c)
	end
	local playersVal = statCard("Players", 1)
	local fpsVal     = statCard("FPS", 2)
	local pingVal    = statCard("Ping", 3)
	local upVal      = statCard("Session", 4)

	-- Info cards
	local function infoCard(title)
		local c = New("Frame", {Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundColor3 = C.Card}, pHome)
		L.Round(c, 12); L.Stroke(c, C.Stroke, 1, 0.5)
		New("UIPadding", {PaddingTop = UDim.new(0, 12), PaddingBottom = UDim.new(0, 12), PaddingLeft = UDim.new(0, 16), PaddingRight = UDim.new(0, 16)}, c)
		New("UIListLayout", {Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder}, c)
		New("TextLabel", {
			Size = UDim2.new(1, 0, 0, 22), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, TextSize = 13,
			TextColor3 = C.Text, TextXAlignment = Enum.TextXAlignment.Left, Text = title, LayoutOrder = 0,
		}, c)
		return c
	end
	local function infoRow(card, key, value, order)
		local r = New("Frame", {Size = UDim2.new(1, 0, 0, 22), BackgroundTransparency = 1, LayoutOrder = order}, card)
		New("TextLabel", {
			Size = UDim2.new(0.4, 0, 1, 0), BackgroundTransparency = 1, Font = Enum.Font.GothamMedium, TextSize = 12,
			TextColor3 = C.Muted, TextXAlignment = Enum.TextXAlignment.Left, Text = key,
		}, r)
		return New("TextLabel", {
			Size = UDim2.new(0.6, 0, 1, 0), Position = UDim2.new(0.4, 0, 0, 0), BackgroundTransparency = 1,
			Font = Enum.Font.GothamMedium, TextSize = 12, TextColor3 = C.Text, TextXAlignment = Enum.TextXAlignment.Right,
			TextTruncate = Enum.TextTruncate.AtEnd, Text = tostring(value),
		}, r)
	end

	local gameCard = infoCard("Game")
	local gameNameVal = infoRow(gameCard, "Name", "Shindo Life", 1)
	infoRow(gameCard, "Place ID", game.PlaceId, 2)
	local jobShort = tostring(game.JobId)
	if #jobShort > 14 then jobShort = string.sub(jobShort, 1, 13) .. "..." end
	if jobShort == "" then jobShort = "-" end
	infoRow(gameCard, "Server", jobShort, 3)
	task.spawn(function()
		local ok, info = pcall(function() return M:GetProductInfo(game.PlaceId) end)
		if ok and info and info.Name then gameNameVal.Text = info.Name end
	end)

	local guideCard = infoCard("Quick guide")
	infoRow(guideCard, "RightControl", "Show / hide the window", 1)
	infoRow(guideCard, "Gear icon", "Set a keybind (toggle or hold)", 2)
	infoRow(guideCard, "Hotkeys", "Floating list of your binds", 3)
	infoRow(guideCard, "Magnifier", "Search every setting", 4)
	infoRow(guideCard, "Settings tab", "Save / load keybind configs", 5)

	L.AddButton(pHome, "Copy Server ID", function()
		if setclipboard then
			pcall(setclipboard, tostring(game.JobId))
			Notify("Server ID copied", true)
		else
			Notify("Your executor has no clipboard support", true)
		end
	end)

	New("TextLabel", {
		Size = UDim2.new(1, 0, 0, 26), BackgroundTransparency = 1, Font = Enum.Font.GothamMedium, TextSize = 11,
		TextColor3 = C.Muted, Text = "Star Hub  -  butterfly squad",
	}, pHome)

	-- Loop de stats (1 update/seg, só quando a Home está visível)
	local frames, startT = 0, tick()
	local hb = R.Heartbeat:Connect(function() frames = frames + 1 end)
	task.spawn(function()
		local last = tick()
		while not SU do
			task.wait(1)
			local now = tick()
			local fps = math.floor(frames / math.max(now - last, 0.001) + 0.5)
			frames = 0
			last = now
			if cHome.Visible then
				playersVal.Text = #P:GetPlayers() .. " / " .. P.MaxPlayers
				fpsVal.Text = tostring(fps)
				local ping = "-"
				pcall(function()
					ping = math.floor(S.Network.ServerStatsItem["Data Ping"]:GetValue() + 0.5) .. " ms"
				end)
				pingVal.Text = ping
				local s = math.floor(now - startT)
				if s >= 3600 then
					upVal.Text = string.format("%d:%02d:%02d", math.floor(s / 3600), math.floor(s / 60) % 60, s % 60)
				else
					upVal.Text = string.format("%d:%02d", math.floor(s / 60), s % 60)
				end
			end
		end
		hb:Disconnect()
	end)
end
-- ===== FIM PARTE 6 =====-- ============================================================================
-- ===== PARTE 7/22 =====
-- ABA COMBAT (parte 1): Silent Aim + Aimlock + helpers de squad/alvo
-- ============================================================================
local Workspace = game:GetService("Workspace")
local Camera = Workspace.CurrentCamera
local Mouse = LP:GetMouse()

-- Compat: expõe CreateTab para o código herdado do 22 Hub
local CreateTab = L.CreateTab

-- Helpers de squad
local _squadNames = {"Squad", "Party", "currentparty", "party", "group", "Group", "squad"}
local _squadCache = setmetatable({}, {__mode = "k"})
local function getSquadVal(player)
	local found
	pcall(function()
		local locs = {player, player.Character, player:FindFirstChild("stat"), player:FindFirstChild("stats"), player:FindFirstChild("Data")}
		for _, loc in ipairs(locs) do
			if not loc then continue end
			for _, n in ipairs(_squadNames) do
				local val = loc:FindFirstChild(n)
				if val then
					if typeof(val) == "Instance" and (val:IsA("StringValue") or val:IsA("IntValue") or val:IsA("ObjectValue")) then
						local s = tostring(val.Value):lower()
						if s ~= "" and s ~= "0" and s ~= "none" and s ~= "false" and s ~= "nil" and s:match("%S") then found = tostring(val.Value); return end
					elseif type(val) == "string" and val ~= "" then
						local s = string.lower(val)
						if s ~= "none" and s ~= "false" and s ~= "nil" and s:match("%S") then found = val; return end
					end
				end
			end
		end
	end)
	return found
end

local function IsSquadMember(p)
	if p == LP then return true end
	if p.Team ~= nil and LP.Team ~= nil and p.Team == LP.Team then return true end
	local now = os.clock()
	local c = _squadCache[p]
	if c and now - c[1] < 0.5 then return c[2] end
	local mine, theirs = getSquadVal(LP), getSquadVal(p)
	local r = (mine and theirs and mine == theirs) and true or false
	if c then c[1], c[2] = now, r else _squadCache[p] = {now, r} end
	return r
end

local function GetCenterPosition()
    return U:GetMouseLocation()
end

local function GetClosestEnemy()
	local center = GetCenterPosition()
	local fovRad = MS.FovSize or 150
	local mode = MS.SAMode or "Closest to Cursor"
	local best = nil
	local bestVal = math.huge

	local myRoot = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
	for _, p in pairs(P:GetPlayers()) do
		if p == LP or not p.Character or IsSquadMember(p) then continue; end
		local root = p.Character:FindFirstChild("HumanoidRootPart")
		local hum = p.Character:FindFirstChild("Humanoid")
		if not root or not hum or hum.Health <= 0 then continue; end

		local dist3D = myRoot and (myRoot.Position - root.Position).Magnitude or math.huge
		if not MS.InfRange and dist3D > (MS.SilentRange or 50) then continue; end

		local pos, onScreen = Camera:WorldToViewportPoint(root.Position)
		if not onScreen then continue; end

		local dist2D = (Vector2.new(pos.X, pos.Y) - center).Magnitude
		if dist2D > fovRad then continue; end

		if mode == "Lowest Health" then
			if hum.Health < bestVal then bestVal = hum.Health; best = p end
		elseif mode == "Closest to Character" then
			if dist3D < bestVal then bestVal = dist3D; best = p end
		else
			if dist2D < bestVal then bestVal = dist2D; best = p end
		end
	end
	return best
end

-- Silent Aim Dual Engine
local CachedAimTarget  = nil
local _sa_cachedCFrame = nil
local _sa_frameSkip    = 0
local _sa_pingRef = nil
pcall(function()
	local ps = S:FindFirstChild("PerformanceStats")
	if ps then _sa_pingRef = ps:FindFirstChild("Ping") end
end)

local _sa_hb = R.Heartbeat:Connect(function()
	if SU then return end
	if not MS.SilentAim then
		CachedAimTarget  = nil
		_sa_cachedCFrame = nil
		return
	end
	_sa_frameSkip = (_sa_frameSkip + 1) % 3
	if _sa_frameSkip ~= 0 then return end

	local enemy = GetClosestEnemy()
	if not enemy or not enemy.Character then
		CachedAimTarget  = nil
		_sa_cachedCFrame = nil
		return
	end
	local root = enemy.Character:FindFirstChild("HumanoidRootPart")
	if not root then CachedAimTarget = nil; _sa_cachedCFrame = nil; return end

	local ping = 165
	if _sa_pingRef then pcall(function() ping = _sa_pingRef:GetValue() end) end
	local dynPred = math.clamp(ping / 1000, 0.05, 0.6)
	local predictedPos = root.Position + (root.AssemblyLinearVelocity * dynPred)
	local camPos = Camera.CFrame.Position

	CachedAimTarget = {
		Player = enemy, Character = enemy.Character, Root = root,
		Position = predictedPos, Velocity = root.AssemblyLinearVelocity, Prediction = dynPred,
	}
	_sa_cachedCFrame = CFrame.new(predictedPos, predictedPos + (predictedPos - camPos).Unit)
end)

local oldNamecall
oldNamecall = hookmetamethod(game, "__namecall", function(self, ...)
	if not MS.SilentAim or not CachedAimTarget then return oldNamecall(self, ...) end
	local method = getnamecallmethod()

	if method == "FireServer" and self.Name == "update" then
		local args = {...}
		if args[1] == "fixmouse" and _sa_cachedCFrame then
			args[2] = _sa_cachedCFrame
			return oldNamecall(self, unpack(args))
		end
		return oldNamecall(self, ...)
	end

	if method == "Raycast" or method == "raycast" then
		local args = {...}
		local direction = args[2]
		if typeof(direction) == "Vector3" and direction.Magnitude <= 50 then
			return oldNamecall(self, ...)
		end
		local origin = args[1]
		if typeof(origin) == "Vector3" and typeof(direction) == "Vector3" then
			args[2] = (CachedAimTarget.Position - origin).Unit * direction.Magnitude
			return oldNamecall(self, unpack(args))
		end
		return oldNamecall(self, ...)
	end

	if method == "FireServer" or method == "fireServer" or method == "InvokeServer" or method == "invokeServer" then
		local args = {...}
		local firstArg = args[1]
		if type(firstArg) == "string" then
			local a = string.lower(firstArg)
			if a:find("mode") or a:find("transform") or a:find("dragon") or a:find("form") or a:find("beast") or a:find("tail") or a:find("tailed") then
				return oldNamecall(self, ...)
			end
		end
		local modified = false
		local targetPos = CachedAimTarget.Position
		for i, arg in pairs(args) do
			if typeof(arg) == "Vector3" then args[i] = targetPos; modified = true
			elseif typeof(arg) == "CFrame" then args[i] = CFrame.new(targetPos); modified = true
			elseif type(arg) == "table" then
				for k, v in pairs(arg) do
					if typeof(v) == "Vector3" then arg[k] = targetPos; modified = true
					elseif typeof(v) == "CFrame" then arg[k] = CFrame.new(targetPos); modified = true end
				end
			end
		end
		if modified then return oldNamecall(self, unpack(args)) end
	end
	return oldNamecall(self, ...)
end)

-- UI Combat 1: Silent Aim + Aimlock
local colLeft, colRight = L.CreateColumns(pCombat)

L.AddSection(colLeft, "Silent Aim")
L.AddToggle(colLeft, "Enable Silent Aim", false, function(v) MS.SilentAim = v end, "BindSilentAim")

L.GearExtras["BindSilentAim"] = function(box)
	local New = L.New
	New("TextLabel", {
		Size = UDim2.new(1, 0, 0, 18), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, TextSize = 10,
		TextColor3 = C.Muted, TextXAlignment = Enum.TextXAlignment.Left, Text = "TARGET MODE", LayoutOrder = 1,
	}, box)
	local modes = {"Closest to Cursor", "Lowest Health", "Closest to Character"}
	local btns = {}
	local function paint()
		local cur = MS.SAMode or "Closest to Cursor"
		for m, b in pairs(btns) do
			local on = (m == cur)
			b.BackgroundColor3 = on and C.Purple or C.Panel
			b.TextColor3 = on and C.AccentText or C.Text
		end
	end
	for i, m in ipairs(modes) do
		local b = New("TextButton", {
			Size = UDim2.new(1, 0, 0, 28), BackgroundColor3 = C.Panel, AutoButtonColor = false,
			Font = Enum.Font.GothamMedium, TextSize = 12, TextColor3 = C.Text, Text = m, LayoutOrder = i + 1,
		}, box)
		L.Round(b, 8)
		btns[m] = b
		b.MouseButton1Click:Connect(function()
			MS.SAMode = m; paint(); if _G.SaveSettings then _G.SaveSettings() end
		end)
	end
	paint()
	L.ConfigHooks[#L.ConfigHooks + 1] = paint
end

L.AddTextBox(colLeft, "Jutsu Range Limit", "Ex: 500", function(v) MS.SilentRange = tonumber(v) or 50 end)
L.AddToggle(colLeft, "Inf Range", false, function(v) MS.InfRange = v end, nil)
L.AddSlider(colLeft, "FOV Size", 10, 800, MS.FovSize or 150, function(v) MS.FovSize = v; if _G.SaveSettings then _G.SaveSettings() end end)
L.AddToggle(colLeft, "Show FOV", false, function(v) MS.ShowFov = v end, nil)

-- Aimlock
do
	local function cfg(k, d) if MS[k] == nil then return d end return MS[k] end
	MS.BindAimlock = MS.BindAimlock or "MB2"
	local AL = {
		Enabled=false, KeyActive=false,
		Mode=cfg("AL_Mode","Hold"), Strength=cfg("AL_Strength",1),
		Part=cfg("AL_Part","Head"), Prediction=cfg("AL_Prediction",0.12),
		MaxDist=cfg("AL_MaxDist",1000), FOV=cfg("AL_FOV",120),
		ShowFOV=cfg("AL_ShowFOV",false), UseFOV=cfg("AL_UseFOV",true),
		TeamCheck=cfg("AL_TeamCheck",false), WallCheck=cfg("AL_WallCheck",false),
		Sticky=cfg("AL_Sticky",false), Priority=cfg("AL_Priority","Cursor"),
	}
	local Target = nil
	local function set(key, value)
		AL[key] = value; MS["AL_"..key] = value
		if _G.SaveSettings then _G.SaveSettings() end
	end

	local ring = Instance.new("Frame", SG)
	ring.Name = "AimlockFOV"; ring.AnchorPoint = Vector2.new(0.5,0.5)
	ring.BackgroundTransparency = 1; ring.BorderSizePixel = 0; ring.Visible = false; ring.ZIndex = 2
	Instance.new("UICorner", ring).CornerRadius = UDim.new(1,0)
	local ringStroke = Instance.new("UIStroke", ring)
	ringStroke.Thickness = 1.5; ringStroke.Color = C.Pink; ringStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

	local rayParams = RaycastParams.new()
	rayParams.FilterType = Enum.RaycastFilterType.Exclude; rayParams.IgnoreWater = true

	local function getPart(char)
		local root = char:FindFirstChild("HumanoidRootPart")
		if AL.Part == "Root" then return root end
		if AL.Part == "Torso" then return char:FindFirstChild("UpperTorso") or char:FindFirstChild("Torso") or root end
		return char:FindFirstChild("Head") or root
	end
	local function isVisible(part, char, cam)
		local origin = cam.CFrame.Position
		local filter = { cam }
		if LP.Character then table.insert(filter, LP.Character) end
		rayParams.FilterDescendantsInstances = filter
		local hit = Workspace:Raycast(origin, part.Position - origin, rayParams)
		return hit == nil or hit.Instance:IsDescendantOf(char)
	end
	local function isValid(p)
		if p == LP then return false end
		local char = p.Character
		local hum = char and char:FindFirstChildOfClass("Humanoid")
		if not hum or hum.Health <= 0 then return false end
		if AL.TeamCheck and p.Team ~= nil and p.Team == LP.Team then return false end
		return true
	end
	local function findTarget(cam)
		local mouse = U:GetMouseLocation()
		local myRoot = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
		local best, bestScore = nil, math.huge
		for _, p in ipairs(P:GetPlayers()) do
			if isValid(p) then
				local char = p.Character; local part = getPart(char)
				if part then
					local sp, onScreen = cam:WorldToViewportPoint(part.Position)
					if onScreen then
						local cursorDist = (Vector2.new(sp.X, sp.Y) - mouse).Magnitude
						local worldDist = (part.Position - (myRoot and myRoot.Position or cam.CFrame.Position)).Magnitude
						if (not AL.UseFOV or cursorDist <= AL.FOV) and worldDist <= AL.MaxDist
							and (not AL.WallCheck or isVisible(part, char, cam)) then
							local score = (AL.Priority == "Distance") and worldDist or cursorDist
							if score < bestScore then bestScore, best = score, char end
						end
					end
				end
			end
		end
		return best
	end
	local function targetStillValid(char, cam)
		local p = char and P:GetPlayerFromCharacter(char)
		if not p or not char.Parent or not isValid(p) then return false end
		local part = getPart(char); if not part then return false end
		if AL.WallCheck and not isVisible(part, char, cam) then return false end
		return true
	end

	local BIND_NAME = "StarAimlock"
	local function shutdown()
		pcall(function() R:UnbindFromRenderStep(BIND_NAME) end)
		pcall(function() ring:Destroy() end)
	end

	R:BindToRenderStep(BIND_NAME, Enum.RenderPriority.Camera.Value + 1, function(dt)
		if SU then shutdown(); return end
		if not _G.HUB_INJECTED then return end
		local cam = Workspace.CurrentCamera; if not cam then return end
		if AL.ShowFOV and AL.UseFOV then
			local m = U:GetMouseLocation()
			ring.Position = UDim2.new(0, m.X, 0, m.Y)
			ring.Size = UDim2.new(0, AL.FOV * 2, 0, AL.FOV * 2)
			ringStroke.Color = (AL.Enabled and AL.KeyActive and Target) and Color3.fromRGB(0,255,120) or C.Pink
			ring.Visible = true
		else ring.Visible = false end

		if not (AL.Enabled and AL.KeyActive) or _G.FREECAM_ACTIVE then Target = nil; return end
		if not (AL.Sticky and Target and targetStillValid(Target, cam)) then Target = findTarget(cam) end
		if not Target then return end
		local part = getPart(Target); if not part then Target = nil; return end
		local aimPos = part.Position
		if AL.Prediction > 0 then
			local root = Target:FindFirstChild("HumanoidRootPart") or part
			aimPos = aimPos + root.AssemblyLinearVelocity * AL.Prediction
		end
		local s = math.clamp(AL.Strength, 0.01, 1)
		local alpha = (s >= 1) and 1 or (1 - (1 - s) ^ (dt * 60))
		cam.CFrame = cam.CFrame:Lerp(CFrame.lookAt(cam.CFrame.Position, aimPos), alpha)
	end)

	L.AddSection(colLeft, "Aimlock")
	L.AddToggle(colLeft, "Enable Aimlock", false, function(v) AL.Enabled = v; if not v then AL.KeyActive = false; Target = nil end end, nil)
	L.AddKeybindRowOnly(colLeft, "Aimlock Key", "BindAimlock", nil)
	L.AddDropdownList(colLeft, "Key Mode", {"Hold", "Toggle"}, AL.Mode, function(v) set("Mode", v); AL.KeyActive = false; Target = nil end)

	local function keyMatches(i)
		local key = MS.BindAimlock
		if not key or key == "None" then return false end
		if i.UserInputType == Enum.UserInputType.Keyboard then return i.KeyCode.Name == key end
		local n = i.UserInputType.Name
		if string.find(n, "MouseButton") then
			local _mbMap = {MouseButton2="MB2",MouseButton3="MB3",MouseButton4="MB4",MouseButton5="MB5",MouseButton6="MB6",MouseButton7="MB7"}
			local m = _mbMap[n] or n:gsub("MouseButton","MB")
			return m == key
		end
		return false
	end
	U.InputBegan:Connect(function(i)
		if SU or not _G.HUB_INJECTED or IB or not AL.Enabled then return end
		if U:GetFocusedTextBox() then return end
		if not keyMatches(i) then return end
		if AL.Mode == "Toggle" then
			AL.KeyActive = not AL.KeyActive; if not AL.KeyActive then Target = nil end
		else AL.KeyActive = true end
	end)
	U.InputEnded:Connect(function(i)
		if SU or IB then return end
		if AL.Mode == "Hold" and keyMatches(i) then AL.KeyActive = false; Target = nil end
	end)

	L.AddTextBox(colLeft, "Strength (0.01 - 1)", "Ex: 1", function(v) local n = tonumber(v); if n then set("Strength", math.clamp(n, 0.01, 1)) end end)
	L.AddDropdownList(colLeft, "Aim Part", {"Head","Torso","Root"}, AL.Part, function(v) set("Part", v) end)
	L.AddDropdownList(colLeft, "Target Priority", {"Cursor","Distance"}, AL.Priority, function(v) set("Priority", v) end)
	L.AddTextBox(colLeft, "Prediction (sec)", "Ex: 0.12", function(v) local n = tonumber(v); if n then set("Prediction", math.clamp(n, 0, 1)) end end)
	L.AddTextBox(colLeft, "Max Distance", "Ex: 1000", function(v) local n = tonumber(v); if n and n > 0 then set("MaxDist", n) end end)
	L.AddSlider(colLeft, "Aimlock FOV", 10, 800, AL.FOV, function(v) set("FOV", v) end)
	L.AddToggle(colLeft, "Use FOV Limit", AL.UseFOV, function(v) set("UseFOV", v) end, nil)
	L.AddToggle(colLeft, "Show Aimlock FOV", AL.ShowFOV, function(v) set("ShowFOV", v) end, nil)
	L.AddToggle(colLeft, "Team Check", AL.TeamCheck, function(v) set("TeamCheck", v) end, nil)
	L.AddToggle(colLeft, "Wall Check", AL.WallCheck, function(v) set("WallCheck", v) end, nil)
	L.AddToggle(colLeft, "Sticky Target", AL.Sticky, function(v) set("Sticky", v) end, nil)
end
-- ===== FIM PARTE 7 =====

-- ============================================================================
-- ===== PARTE 8/22 =====
-- ABA COMBAT (parte 2): ESP + Radar + Auto PB + FSK Rotator
-- ============================================================================
L.AddSection(colRight, "ESP")
L.AddToggle(colRight, "Enable ESP", false, function(v) MS.ESPOld = v end, "BindESP")
L.AddToggle(colRight, "Dynamic Glow (Green/Red)", false, function(v) MS.ESPGlow = v end, nil)
L.AddToggle(colRight, "Show ESP Radar", false, function(v) MS.ShowRadar = v end, nil)
L.AddSlider(colRight, "Max Radar Distance", 50, 1000, 250, function(v) MS.RadarRange = v end)
L.AddToggle(colRight, "Show Distance", false, function(v) MS.ShowDist = v end, nil)
L.AddToggle(colRight, "Show Mode (Purple MD)", false, function(v) MS.ShowMD = v end, nil)

-- ESP & Radar loop
do
	local espDrawings = {}
	local fovGui = Instance.new("ScreenGui")
	fovGui.Name = "StarHub_FovGui"; fovGui.IgnoreGuiInset = true
	fovGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	fovGui.Parent = hui or LP:FindFirstChildOfClass("PlayerGui")

	local fovFrame = Instance.new("Frame", fovGui)
	fovFrame.BackgroundColor3 = C.Pink; fovFrame.BackgroundTransparency = 1
	fovFrame.AnchorPoint = Vector2.new(0.5,0.5); fovFrame.BorderSizePixel = 0; fovFrame.Visible = false
	Instance.new("UICorner", fovFrame).CornerRadius = UDim.new(1,0)
	local fovStroke = Instance.new("UIStroke", fovFrame)
	fovStroke.Color = C.Pink; fovStroke.Thickness = 1.5; fovStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

	local radarGui = Instance.new("ScreenGui")
	radarGui.Name = "StarHub_RadarGui"; radarGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	radarGui.Parent = hui or LP:FindFirstChildOfClass("PlayerGui")

	local radarFrame = Instance.new("Frame", radarGui)
	radarFrame.Name = "RadarFrame"; radarFrame.Size = UDim2.new(0,220,0,220)
	radarFrame.Position = UDim2.new(1,-240,0.5,-110)
	radarFrame.BackgroundColor3 = Color3.fromRGB(15,15,15); radarFrame.BackgroundTransparency = 0.2
	radarFrame.Active = true; radarFrame.Draggable = true; radarFrame.Visible = false
	Instance.new("UICorner", radarFrame).CornerRadius = UDim.new(1,0)
	local radarStroke = Instance.new("UIStroke", radarFrame)
	radarStroke.Color = C.Pink; radarStroke.Thickness = 2

	local rLineV = Instance.new("Frame", radarFrame)
	rLineV.Size = UDim2.new(0,1,1,0); rLineV.Position = UDim2.new(0.5,0,0,0)
	rLineV.BackgroundColor3 = Color3.fromRGB(255,255,255); rLineV.BackgroundTransparency = 0.8; rLineV.BorderSizePixel = 0
	local rLineH = Instance.new("Frame", radarFrame)
	rLineH.Size = UDim2.new(1,0,0,1); rLineH.Position = UDim2.new(0,0,0.5,0)
	rLineH.BackgroundColor3 = Color3.fromRGB(255,255,255); rLineH.BackgroundTransparency = 0.8; rLineH.BorderSizePixel = 0
	local rCenter = Instance.new("Frame", radarFrame)
	rCenter.Size = UDim2.new(0,6,0,6); rCenter.Position = UDim2.new(0.5,-3,0.5,-3)
	rCenter.BackgroundColor3 = Color3.fromRGB(255,255,255); rCenter.BorderSizePixel = 0
	Instance.new("UICorner", rCenter).CornerRadius = UDim.new(1,0)

	local radarDots = {}
	local function createRadarDot()
		local dot = Instance.new("Frame")
		dot.Size = UDim2.new(0,8,0,8); dot.BackgroundColor3 = Color3.fromRGB(255,50,50); dot.BorderSizePixel = 0
		Instance.new("UICorner", dot).CornerRadius = UDim.new(1,0)
		local txt = Instance.new("TextLabel", dot)
		txt.Size = UDim2.new(0,100,0,12); txt.Position = UDim2.new(0.5,-50,1,1)
		txt.BackgroundTransparency = 1; txt.TextColor3 = Color3.fromRGB(255,255,255)
		txt.Font = Enum.Font.GothamMedium; txt.TextSize = 10
		Instance.new("UIStroke", txt).Thickness = 1
		local hpBg = Instance.new("Frame", dot)
		hpBg.Size = UDim2.new(0,24,0,3); hpBg.Position = UDim2.new(0.5,-12,1,14)
		hpBg.BackgroundColor3 = Color3.fromRGB(20,20,20); hpBg.BorderSizePixel = 0
		local hpFill = Instance.new("Frame", hpBg)
		hpFill.Size = UDim2.new(1,0,1,0); hpFill.BackgroundColor3 = Color3.fromRGB(50,255,50); hpFill.BorderSizePixel = 0
		dot.Parent = radarFrame
		return dot, txt, hpFill
	end

	local function TrackPlayerDodges(player, esp)
		local function onChild(child)
			local n = string.lower(child.Name)
			if string.find(n,"dodge") or string.find(n,"iframe") or string.find(n,"invinc") or string.find(n,"substitution") then
				esp.LastDodge = tick() + 25
			end
		end
		if esp.CharConn then esp.CharConn:Disconnect() end
		esp.CharConn = player.CharacterAdded:Connect(function(char)
			if esp.ChildConn then esp.ChildConn:Disconnect() end
			esp.ChildConn = char.ChildAdded:Connect(onChild)
		end)
		if player.Character then
			if esp.ChildConn then esp.ChildConn:Disconnect() end
			esp.ChildConn = player.Character.ChildAdded:Connect(onChild)
		end
		if esp.StatConn then esp.StatConn:Disconnect() end
		local stat = player:FindFirstChild("stat")
		if stat then esp.StatConn = stat.ChildAdded:Connect(onChild) end
	end

	local function createHpBillboard(head)
		local W = 100
		local bb = Instance.new("BillboardGui")
		bb.Name = "StarHub_ESP"; bb.Adornee = head; bb.Parent = head
		bb.Size = UDim2.new(0, W + 40, 0, 70); bb.StudsOffset = Vector3.new(0, 3.2, 0)
		bb.AlwaysOnTop = true; bb.Enabled = false; bb.MaxDistance = 10000000

		local fr = Instance.new("Frame", bb)
		fr.Size = UDim2.new(0, W, 1, 0); fr.BackgroundTransparency = 1

		local nmTxt = Instance.new("TextLabel", fr)
		nmTxt.Size = UDim2.new(0,100,0,15); nmTxt.Position = UDim2.new(0.5,-50,0,2)
		nmTxt.BackgroundTransparency = 1; nmTxt.TextColor3 = Color3.fromRGB(255,255,255)
		nmTxt.Font = Enum.Font.GothamMedium; nmTxt.TextSize = 11; nmTxt.Text = ""
		Instance.new("UIStroke", nmTxt).Thickness = 1

		local hpBg = Instance.new("Frame", fr)
		hpBg.Size = UDim2.new(0,70,0,4); hpBg.Position = UDim2.new(0.5,-35,0,20)
		hpBg.BackgroundColor3 = Color3.fromRGB(40,40,40); hpBg.BorderSizePixel = 0
		Instance.new("UICorner", hpBg).CornerRadius = UDim.new(0,4)
		local hpStk = Instance.new("UIStroke", hpBg); hpStk.Thickness = 1; hpStk.Color = Color3.fromRGB(0,0,0)
		local hpFill = Instance.new("Frame", hpBg)
		hpFill.Size = UDim2.new(1,0,1,0); hpFill.BackgroundColor3 = Color3.fromRGB(255,215,0); hpFill.BorderSizePixel = 0
		Instance.new("UICorner", hpFill).CornerRadius = UDim.new(0,4)

		local cdBox = Instance.new("Frame", fr)
		cdBox.Size = UDim2.new(0,16,0,16); cdBox.Position = UDim2.new(0.5,38,0,14)
		cdBox.BackgroundColor3 = Color3.fromRGB(20,20,20); cdBox.BackgroundTransparency = 0.2; cdBox.Visible = false
		Instance.new("UICorner", cdBox).CornerRadius = UDim.new(0,4)
		local cdStk = Instance.new("UIStroke", cdBox); cdStk.Thickness = 1; cdStk.Color = Color3.fromRGB(255,60,60); cdStk.Enabled = true
		local cdTxt = Instance.new("TextLabel", cdBox)
		cdTxt.Size = UDim2.new(1,0,1,0); cdTxt.BackgroundTransparency = 1
		cdTxt.Font = Enum.Font.GothamBlack; cdTxt.TextSize = 10; cdTxt.TextColor3 = Color3.fromRGB(255,60,60); cdTxt.Text = ""; cdTxt.ZIndex = 3
		Instance.new("UIStroke", cdTxt).Color = Color3.fromRGB(0,0,0)
		local cdIcon = Instance.new("ImageLabel", cdBox)
		cdIcon.Size = UDim2.new(1,-2,1,-2); cdIcon.Position = UDim2.new(0,1,0,1)
		cdIcon.BackgroundTransparency = 1; cdIcon.Image = "rbxassetid://11600642540"; cdIcon.ZIndex = 2
		Instance.new("UICorner", cdIcon).CornerRadius = UDim.new(0,4)

		local mdTxt = Instance.new("TextLabel", fr)
		mdTxt.Size = UDim2.new(0,50,0,16); mdTxt.Position = UDim2.new(0.5,-25,0,28)
		mdTxt.BackgroundColor3 = Color3.fromRGB(25,25,30); mdTxt.BackgroundTransparency = 0.2
		mdTxt.TextColor3 = Color3.fromRGB(170,0,255); mdTxt.Font = Enum.Font.GothamBold; mdTxt.TextSize = 12
		mdTxt.Text = ""; mdTxt.Visible = false
		Instance.new("UICorner", mdTxt).CornerRadius = UDim.new(0,4)
		Instance.new("UIStroke", mdTxt).Thickness = 1

		local distTxt = Instance.new("TextLabel", fr)
		distTxt.Size = UDim2.new(1,-8,0,14); distTxt.Position = UDim2.new(0,4,0,44)
		distTxt.BackgroundTransparency = 1; distTxt.TextColor3 = Color3.fromRGB(200,200,200)
		distTxt.Font = Enum.Font.GothamMedium; distTxt.TextSize = 11; distTxt.Text = ""; distTxt.Visible = false
		Instance.new("UIStroke", distTxt).Thickness = 1

		return bb, hpFill, cdStk, cdTxt, nmTxt, distTxt, mdTxt
	end

	local function GetESP(player)
		if not espDrawings[player] then
			local char = player.Character
			local head = char and char:FindFirstChild("Head")
			if not head then return nil end
			local bb, hpFill, cdStk, cdTxt, nmTxt, distTxt, mdTxt = createHpBillboard(head)
			espDrawings[player] = {
				Glow = Instance.new("Highlight"), BB = bb, HpFill = hpFill,
				CdStroke = cdStk, CdTxt = cdTxt, NmTxt = nmTxt, DistTxt = distTxt, MdTxt = mdTxt,
				LastDodge = 0, FakeMD = 10000,
			}
			local d = espDrawings[player]
			d.Glow.FillTransparency = 0.5; d.Glow.OutlineTransparency = 0
			d.Glow.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
			TrackPlayerDodges(player, d)
		end
		return espDrawings[player]
	end
	local function ClearESP(player)
		if espDrawings[player] then
			for k, v in pairs(espDrawings[player]) do
				if type(v) == "userdata" then
					if k == "CharConn" or k == "ChildConn" or k == "StatConn" then pcall(function() v:Disconnect() end)
					elseif k ~= "LastDodge" and k ~= "FakeMD" then
						pcall(function()
							if v:IsA("BillboardGui") then v.Enabled = false end
							if v:IsA("Highlight") then v.Adornee = nil end
							v:Destroy()
						end)
					end
				end
			end
			espDrawings[player] = nil
		end
	end
	local function ClearRadar(player)
		if radarDots[player] then
			pcall(function() radarDots[player].Dot:Destroy() end)
			radarDots[player] = nil
		end
	end
	P.PlayerRemoving:Connect(function(p) ClearESP(p); ClearRadar(p) end)

	local _espConn, _espSlowT = nil, 0
	_espConn = R.RenderStepped:Connect(function()
		if SU then
			for _, p in pairs(P:GetPlayers()) do ClearESP(p); ClearRadar(p) end
			pcall(function() fovGui:Destroy() end); pcall(function() radarGui:Destroy() end)
			_espConn:Disconnect(); return
		end
		if not _G.HUB_INJECTED then return end
		local _now = os.clock(); local slow = _now >= _espSlowT
		if slow then _espSlowT = _now + 0.1 end

		if MS.ShowRadar then radarFrame.Visible = true
		else radarFrame.Visible = false; for _, d in pairs(radarDots) do d.Dot.Visible = false end end

		if MS.ShowFov then
			fovFrame.Visible = true
			local center = GetCenterPosition(); local r = MS.FovSize or 150
			fovFrame.Position = UDim2.new(0, center.X, 0, center.Y); fovFrame.Size = UDim2.new(0, r * 2, 0, r * 2)
		else fovFrame.Visible = false end

		if not MS.ESPOld and not MS.ShowRadar then
			for _, p in pairs(P:GetPlayers()) do
				local e = espDrawings[p]
				if e then e.BB.Enabled = false; e.Glow.Adornee = nil end
				if radarDots[p] then radarDots[p].Dot.Visible = false end
			end
			return
		end

		for _, p in pairs(P:GetPlayers()) do
			if p == LP then continue end
			local isSquad = IsSquadMember(p)
			if isSquad then ClearESP(p); ClearRadar(p); continue end

			local char = p.Character
			local root = char and char:FindFirstChild("HumanoidRootPart")
			local hum  = char and char:FindFirstChild("Humanoid")
			local head = char and char:FindFirstChild("Head")

			if MS.ShowRadar and char and root and hum and hum.Health > 0 then
				local maxR = MS.RadarRange or 250
				local myChar = LP.Character
				local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
				local camPos = Camera.CFrame.Position
				local refPos = (_G.FREECAM_ACTIVE and camPos) or (myRoot and myRoot.Position) or camPos
				if refPos then
					local dist = (root.Position - refPos).Magnitude
					if dist <= maxR then
						if not radarDots[p] then
							local dot, txt, hpF = createRadarDot()
							radarDots[p] = {Dot = dot, Txt = txt, HpF = hpF}
						end
						local rd = radarDots[p]; rd.Dot.Visible = true
						local rel = Camera.CFrame:PointToObjectSpace(root.Position)
						local angle = math.atan2(rel.X, -rel.Z)
						local rScale = dist / maxR
						local offset = rScale * (radarFrame.AbsoluteSize.X / 2 - 8)
						local rx = math.sin(angle) * offset; local ry = -math.cos(angle) * offset
						rd.Dot.Position = UDim2.new(0.5, rx - 4, 0.5, ry - 4)
						if slow then
							rd.Dot.BackgroundColor3 = Color3.fromRGB(255,50,50)
							rd.Txt.Text = p.Name .. " [" .. math.floor(dist) .. "m]"
							local hpR = math.clamp(hum.Health/math.max(hum.MaxHealth,1), 0, 1)
							rd.HpF.Size = UDim2.new(hpR, 0, 1, 0)
							if hpR > 0.6 then rd.HpF.BackgroundColor3 = Color3.fromRGB(50,255,50)
							elseif hpR > 0.3 then rd.HpF.BackgroundColor3 = Color3.fromRGB(255,255,50)
							else rd.HpF.BackgroundColor3 = Color3.fromRGB(255,50,50) end
						end
					else if radarDots[p] then radarDots[p].Dot.Visible = false end end
				else if radarDots[p] then radarDots[p].Dot.Visible = false end end
			else if radarDots[p] then radarDots[p].Dot.Visible = false end end

			if not MS.ESPOld then
				local e = espDrawings[p]
				if e then e.BB.Enabled = false; e.Glow.Adornee = nil end
				continue
			end
			if not char or not root or not hum or not head or hum.Health <= 0 then
				local e = espDrawings[p]; if e then e.BB.Enabled = false; e.Glow.Adornee = nil end
				continue
			end
			local esp = espDrawings[p]
			if esp and not esp.BB.Parent then ClearESP(p); esp = nil end
			if not esp then esp = GetESP(p) end
			if not esp then continue end
			if esp.BB.Adornee ~= head then esp.BB.Adornee = head; esp.BB.Parent = head end
			local _, onScreen = Camera:WorldToViewportPoint(root.Position)
			if not onScreen then esp.BB.Enabled = false; esp.Glow.Adornee = nil; continue end

			esp.BB.Enabled = true
			if slow then
				esp.NmTxt.Text = p.Name
				local maxHp = math.max(hum.MaxHealth, 1)
				local hpR = math.clamp(hum.Health / maxHp, 0, 1)
				esp.HpFill.Size = UDim2.new(hpR, 0, 1, 0)
				local hpColor
				if hpR > 0.6 then local t = (hpR - 0.6) / 0.4; hpColor = Color3.fromRGB(math.floor(255*(1-t)), 220, 0)
				elseif hpR > 0.3 then local t = (hpR - 0.3) / 0.3; hpColor = Color3.fromRGB(255, math.floor(200*t + 60*(1-t)), 0)
				else local t = hpR / 0.3; hpColor = Color3.fromRGB(255, math.floor(60*t), 0) end
				esp.HpFill.BackgroundColor3 = hpColor

				if MS.ShowDist then
					local dist = math.floor((Camera.CFrame.Position - root.Position).Magnitude)
					esp.DistTxt.Text = "[" .. tostring(dist) .. "m]"; esp.DistTxt.Visible = true
				else esp.DistTxt.Visible = false end

				if MS.ShowMD then
					local realMd = nil
					if char and char:FindFirstChild("combat") then
						local modeVal = char.combat:FindFirstChild("mode")
						if modeVal and (modeVal:IsA("IntValue") or modeVal:IsA("IntConstrainedValue") or modeVal:IsA("NumberValue")) then
							realMd = tonumber(modeVal.Value)
						end
					end
					if not realMd then
						local lastMode = p:FindFirstChild("lastmode")
						if lastMode and tonumber(lastMode.Value) then realMd = tonumber(lastMode.Value) end
					end
					local mdValue = realMd or 10000
					esp.MdTxt.Visible = true
					if mdValue >= 1000 then esp.MdTxt.Text = string.format("%.2fk", mdValue / 1000):gsub("%.", ",")
					else esp.MdTxt.Text = tostring(math.floor(mdValue)) end
					esp.MdTxt.TextColor3 = (mdValue < 1) and Color3.fromRGB(255,50,50) or Color3.fromRGB(170,0,255)
				else esp.MdTxt.Visible = false end

				esp.CdStroke.Parent.Visible = true
				if tick() < esp.LastDodge then
					esp.CdStroke.Enabled = true
					esp.CdTxt.Text = tostring(math.ceil(esp.LastDodge - tick()))
				else esp.CdStroke.Enabled = false; esp.CdTxt.Text = "" end
			end

			if MS.ESPGlow then
				esp.Glow.Adornee = char
				if not esp.Glow.Parent then esp.Glow.Parent = hui or LP:FindFirstChildOfClass("PlayerGui") end
				if not esp.LastGlowCheck or tick() - esp.LastGlowCheck > 0.15 then
					esp.LastGlowCheck = tick()
					local origin = Camera.CFrame.Position
					local params = RaycastParams.new()
					params.FilterDescendantsInstances = {Camera, LP.Character}
					params.FilterType = Enum.RaycastFilterType.Exclude
					local result = Workspace:Raycast(origin, head.Position - origin, params)
					esp.IsVisibleCache = not (result and result.Instance and not result.Instance:IsDescendantOf(char))
				end
				local highlightColor = esp.IsVisibleCache and Color3.fromRGB(50,255,50) or Color3.fromRGB(255,50,50)
				esp.Glow.OutlineColor = highlightColor; esp.Glow.FillColor = highlightColor
				esp.Glow.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
			else esp.Glow.Adornee = nil end
		end
	end)
end

-- Auto PB + FSK Rotator (Misc do 22 Hub movidos aqui para Combat)
L.AddSection(colRight, "Auto PB (Perfect Block)")
do
	local VIM = game:GetService("VirtualInputManager")
	local pbThreshold = MS.AutoPB_Threshold or 200000
	local pbActive = false; local pbTriggered = false; local pbConn = nil
	local function getDamageCounter()
		local char = LP.Character
		if char then
			local combat = char:FindFirstChild("combat")
			if combat then
				local dc = combat:FindFirstChild("damagecounter")
				if dc and dc.Value then return tonumber(dc.Value) or 0 end
			end
		end
		return 0
	end
	local function clickBothButtons()
		pcall(function()
			if VIM then
				VIM:SendMouseButtonEvent(0,0,1,true,game,0); VIM:SendMouseButtonEvent(0,0,0,true,game,0)
				task.wait(0.001)
				VIM:SendMouseButtonEvent(0,0,0,false,game,0); VIM:SendMouseButtonEvent(0,0,1,false,game,0)
			end
		end)
	end
	local function startPB()
		if pbConn then return end
		pbTriggered = false
		pbConn = R.Heartbeat:Connect(function()
			if SU or not pbActive then return end
			if pbTriggered then return end
			local dmg = getDamageCounter()
			if dmg >= pbThreshold then
				pbTriggered = true; clickBothButtons()
				Notify("Auto PB Triggered! Damage: " .. math.floor(dmg), true)
				task.wait(1); pbTriggered = false
			end
		end)
	end
	local function stopPB()
		if pbConn then pbConn:Disconnect(); pbConn = nil end
		pbTriggered = false
	end
	L.AddToggle(colRight, "Enable Auto PB", false, function(v)
		pbActive = v; MS.AutoPB_Enabled = v
		if v then startPB() else stopPB() end
		if _G.SaveSettings then _G.SaveSettings() end
	end, "BindAutoPB")
	L.AddTextBox(colRight, "PB Threshold", tostring(pbThreshold), function(v)
		local n = tonumber(v)
		if n and n > 0 then pbThreshold = n; MS.AutoPB_Threshold = n; if _G.SaveSettings then _G.SaveSettings() end; Notify("Auto PB threshold set to " .. n, true) end
	end)
end

L.AddSection(colRight, "FSK Taijutsu Rotator")
do
	local repStorage = game:GetService("ReplicatedStorage")
	local se = LP:FindFirstChild("startevent") or LP:WaitForChild("startevent", 5)
	local repAllJutsu = repStorage:FindFirstChild("alljutsu")
	local subFolder = repAllJutsu and repAllJutsu:FindFirstChild("subjutsu")
	local taiFolder = repAllJutsu and repAllJutsu:FindFirstChild("taijutsu")
	local autoDodge = taiFolder and taiFolder:FindFirstChild("taijutsudodge")
	local bypassPool = {}
	local function addPool(folder, name) if folder then local item = folder:FindFirstChild(name); if item then table.insert(bypassPool, item) end end end
	addPool(subFolder, "logsub"); addPool(taiFolder, "leafhurricane"); addPool(taiFolder, "lionsbarrage")
	addPool(taiFolder, "dynamicentry"); addPool(taiFolder, "mightyfist"); addPool(taiFolder, "uzumakibarrage")
	addPool(taiFolder, "primarylotus"); addPool(taiFolder, "risingwind"); addPool(taiFolder, "combobreaker"); addPool(taiFolder, "blossomfist")
	local function getKeySlots()
		local slots = {}
		pcall(function()
			local statz = LP:FindFirstChild("statz"); local kFolder = statz and statz:FindFirstChild("keys")
			if kFolder then for _, child in ipairs(kFolder:GetChildren()) do table.insert(slots, child.Name:lower()) end end
		end)
		if #slots == 0 then slots = {"r","t","y","f","g","z","x","c"} end
		return slots
	end
	local poolIdx, slotIdx, isSwapping = 1, 1, false
	local function runCycle()
		if isSwapping or not se or not autoDodge or #bypassPool == 0 then return end
		isSwapping = true
		pcall(function()
			local slots = getKeySlots()
			local currentSlot = slots[slotIdx] or "r"
			local nextIdx = (slotIdx % #slots) + 1
			local nextSlot = slots[nextIdx] or "t"
			local placeholder = bypassPool[poolIdx]
			se:FireServer("equipjutsu", currentSlot, placeholder)
			task.wait(0.02)
			se:FireServer("equipjutsu", nextSlot, autoDodge)
			poolIdx = (poolIdx % #bypassPool) + 1; slotIdx = nextIdx
			Notify("Rotator: Cleared [" .. currentSlot:upper() .. "] -> Dodge in [" .. nextSlot:upper() .. "]", true)
		end)
		isSwapping = false
	end
	L.AddButton(colRight, "Run Progressive Dodge Cycle", runCycle)
	L.AddKeybindRowOnly(colRight, "Bind: Taijutsu Cycle Macro", "BindRotatorMacro", runCycle)
end
-- ===== FIM PARTE 8 =====

-- ============================================================================
-- ===== PARTE 9/22 =====
-- ABA COMBAT (parte 3): Didactor Power + Extreme Bug + DrFate+DrStrange + Anti-Lag
-- ============================================================================
do
	local _dp_Players = P
	local _dp_ReplicatedStorage = game:GetService("ReplicatedStorage")
	local _dp_RunService = R
	local _dp_LocalPlayer = LP

	local _dp_active = false
	local _dp_start, _dp_stop, _dp_singleShot
	local _dp_setStrength, _dp_getStrength, _dp_isRunning
	local _dp_setSingleShot, _dp_getSingleShot, _dp_setSelfAntiLag
	local _dp_startBlocker, _dp_stopBlocker
	local _dp_fireBlocked = false
	local _dp_token = 0
	local _dp_running = false
	local _dp_selfAntiLag = true

	local function _dp_enable()
		if _dp_active then return end
		_dp_active = true
		local alive = true; local hookInstalled = false; local blockConns = {}; local strength = 3
		local function safe(fn) local ok, r = pcall(fn); if ok then return r end end
		local function newToken() _dp_token += 1; return _dp_token end

		local function installHook()
			if hookInstalled then return end
			local remote = _dp_LocalPlayer:FindFirstChild("startevent")
			if not remote then return end
			safe(function()
				local orig = remote.FireServer
				hookfunction(orig, function(self, ...)
					if _dp_fireBlocked then return nil end
					return orig(self, ...)
				end)
				hookInstalled = true
			end)
		end
		local function nukeObj(obj)
			if not obj or not obj.Parent then return end
			safe(function()
				for _, d in ipairs(obj:GetDescendants()) do
					if d:IsA("LocalScript") or d:IsA("Script") then d.Disabled = true end
				end
				obj:Destroy()
			end)
		end
		local function shouldNuke(obj)
			local n = string.lower(obj.Name)
			return n == "airbendstaff" or n == "puppetart" or n == "windstaff" or n == "puppetcontrol" or n == "puppet"
		end
		local function nukeAll()
			safe(function()
				local char = _dp_LocalPlayer.Character
				if char then
					for _, c in ipairs(char:GetChildren()) do if shouldNuke(c) then nukeObj(c) end end
					for _, d in ipairs(char:GetDescendants()) do
						if d:IsA("Attachment") then
							local nl = string.lower(d.Name)
							if nl == "puppetcontrol" or nl == "puppet" then safe(function() d:Destroy() end) end
						end
					end
				end
			end)
			safe(function()
				local pp = workspace:FindFirstChild("projectileparent"); if not pp then return end
				local pf = pp:FindFirstChild(_dp_LocalPlayer.Name .. "mouse"); if not pf then return end
				for _, c in ipairs(pf:GetChildren()) do if shouldNuke(c) then nukeObj(c) end end
			end)
		end

		local _blockerRunning = false
		local function startBlocker()
			if _blockerRunning then return end
			_blockerRunning = true; nukeAll()
			local function hookChar(char)
				if not char then return end
				table.insert(blockConns, char.ChildAdded:Connect(function(c) if shouldNuke(c) then nukeObj(c) end end))
				table.insert(blockConns, char.DescendantAdded:Connect(function(d)
					if d:IsA("Attachment") then
						local nl = string.lower(d.Name)
						if nl == "puppetcontrol" or nl == "puppet" then safe(function() d:Destroy() end) end
					end
				end))
			end
			hookChar(_dp_LocalPlayer.Character)
			table.insert(blockConns, _dp_LocalPlayer.CharacterAdded:Connect(hookChar))
			safe(function()
				local pp = workspace:FindFirstChild("projectileparent"); if not pp then return end
				local function watchFolder(pf)
					if not pf or pf.Name ~= _dp_LocalPlayer.Name .. "mouse" then return end
					table.insert(blockConns, pf.ChildAdded:Connect(function(c) if shouldNuke(c) then nukeObj(c) end end))
				end
				watchFolder(pp:FindFirstChild(_dp_LocalPlayer.Name .. "mouse"))
				table.insert(blockConns, pp.ChildAdded:Connect(watchFolder))
			end)
			local _nAcc = 0
			table.insert(blockConns, _dp_RunService.Heartbeat:Connect(function(dt) _nAcc += dt; if _nAcc < 0.1 then return end; _nAcc = 0; nukeAll() end))
		end
		local function stopBlocker()
			if not _blockerRunning then return end
			_blockerRunning = false
			for _, c in ipairs(blockConns) do safe(function() c:Disconnect() end) end
			blockConns = {}
		end

		local singleShotMode = false
		local function fireRemote(toggle, myToken)
			if _dp_token ~= myToken then return end
			if _dp_fireBlocked then return end
			local remote = _dp_LocalPlayer:FindFirstChild("startevent")
			local folder = _dp_ReplicatedStorage:FindFirstChild("alljutsu")
			if folder then folder = folder:FindFirstChild("FIGHTINGSTYLES") end
			if folder then folder = folder:FindFirstChild(toggle and "puppetart" or "airbending") end
			if not remote or not folder then return end
			safe(function() remote:FireServer("selectmartialstyle", folder) end)
		end
		local function lagLoopP(myToken, batch, waitT)
			local toggle = math.random() > 0.5
			while alive and _dp_token == myToken do
				for i = 1, batch do
					if _dp_token ~= myToken then return end
					fireRemote(toggle, myToken); toggle = not toggle
				end
				task.wait(waitT)
			end
		end
		local function megaCleaner(myToken)
			while alive and _dp_token == myToken do nukeAll(); task.wait(0.05) end
		end
		local function stopAll()
			_dp_fireBlocked = true; newToken(); _dp_running = false
			task.wait(0.5); nukeAll()
			task.delay(1, function() _dp_fireBlocked = false end)
		end
		local function startRun()
			if _dp_running then return end
			installHook(); _dp_fireBlocked = false; _dp_running = true
			local myToken = newToken(); local lvl = strength
			local threads, batch, waitT
			if lvl <= 2 then threads = lvl; batch = lvl * 5; waitT = 0.16 - lvl * 0.015
			else
				threads = math.clamp(math.floor(lvl / 2), 1, 25); batch = lvl * 8
				waitT = (lvl >= 25) and 0.001 or math.max(0.001, 0.18 - lvl * 0.006)
			end
			for i = 1, threads do task.spawn(function() lagLoopP(myToken, batch, waitT) end) end
			task.spawn(function() megaCleaner(myToken) end)
		end
		local function singleShot()
			if _dp_running then return end
			installHook(); _dp_fireBlocked = false; _dp_running = true
			local myToken = newToken(); local lvl = strength
			local batch = lvl <= 2 and lvl * 5 or lvl * 8
			task.spawn(function()
				local toggle = math.random() > 0.5
				for i = 1, batch do
					if _dp_token ~= myToken then return end
					fireRemote(toggle, myToken); toggle = not toggle
				end
				_dp_fireBlocked = true; newToken(); _dp_running = false
				task.wait(0.3); nukeAll()
				task.delay(0.5, function() _dp_fireBlocked = false end)
			end)
		end

		_dp_start = startRun; _dp_stop = stopAll; _dp_singleShot = singleShot
		_dp_startBlocker = startBlocker; _dp_stopBlocker = stopBlocker
		_dp_setSingleShot = function(v) singleShotMode = v end
		_dp_getSingleShot = function() return singleShotMode end
		_dp_setSelfAntiLag = function(v) _dp_selfAntiLag = v end
		_dp_getSelfAntiLag = function() return _dp_selfAntiLag end
		_dp_setStrength = function(n) n = tonumber(n); if n then strength = math.clamp(math.floor(n), 1, 50) end; return strength end
		_dp_getStrength = function() return strength end
		_dp_isRunning = function() return _dp_running end
	end

	DP = DP or {}
	function DP.SetEnabled(on)
		if on then _dp_enable()
		else if _dp_start then pcall(_dp_stop) end; _dp_active = false end
	end
	function DP.IsRunning() return _dp_isRunning and _dp_isRunning() or false end
	function DP.Start() if _dp_start then _dp_start() end end
	function DP.Stop() if _dp_stop then _dp_stop() end end
	function DP.SingleShot() if _dp_singleShot then _dp_singleShot() end end
	function DP.SetSingleShot(v) if _dp_setSingleShot then _dp_setSingleShot(v) end end
	function DP.GetSingleShot() return _dp_getSingleShot and _dp_getSingleShot() or false end
	function DP.SetStrength(n) if _dp_setStrength then return _dp_setStrength(n) end end
	function DP.GetStrength() return _dp_getStrength and _dp_getStrength() or 3 end
	function DP.SetSelfAntiLag(v) if _dp_setSelfAntiLag then _dp_setSelfAntiLag(v) end end
	function DP.GetSelfAntiLag() return _dp_getSelfAntiLag and _dp_getSelfAntiLag() or false end
	function DP.StartBlocker() if _dp_startBlocker then _dp_startBlocker() end end
	function DP.StopBlocker() if _dp_stopBlocker then _dp_stopBlocker() end end
	DP.SetEnabled(true)

	local _ui_mainAntiLagOn = false
	function _updateBlocker()
		if DP.IsRunning() or _ui_mainAntiLagOn or DP.GetSelfAntiLag() then DP.StartBlocker() else DP.StopBlocker() end
	end

	L.AddSection(colRight, "Didactor Power")
	L.AddSlider(colRight, "Didactor Strength", 1, 50, DP.GetStrength(), function(v) DP.SetStrength(math.floor(v)) end)
	L.AddToggle(colRight, "Single Shot Mode", false, function(v) DP.SetSingleShot(v) end, nil)

	-- Extreme Bug
	local ExtremeBugModule = {}
	ExtremeBugModule.Enabled = false
	ExtremeBugModule.OriginalCFrame = nil
	local _eb_selectedTargets = {}
	function ExtremeBugModule.Start()
		local ch = LP.Character; if not ch then return end
		local hrp = ch:FindFirstChild("HumanoidRootPart"); local hum = ch:FindFirstChildOfClass("Humanoid")
		if not hrp or not hum then return end
		ExtremeBugModule.OriginalCFrame = hrp.CFrame
		hum.PlatformStand = true; hum:ChangeState(Enum.HumanoidStateType.Physics)
		for i = 1, 25 do
			task.spawn(function()
				local bv = Instance.new("BodyVelocity")
				bv.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
				bv.Velocity = Vector3.new(math.random(-100000,100000), 500000, math.random(-100000,100000))
				bv.Parent = hrp
				local bav = Instance.new("BodyAngularVelocity")
				bav.MaxTorque = Vector3.new(math.huge, math.huge, math.huge)
				bav.AngularVelocity = Vector3.new(math.random(-1000,1000), math.random(-1000,1000), math.random(-1000,1000))
				bav.Parent = hrp
				game:GetService("Debris"):AddItem(bv, 0.02); game:GetService("Debris"):AddItem(bav, 0.02)
			end)
		end
		task.spawn(function()
			while ExtremeBugModule.Enabled do
				local targetList = {}
				for pName, _ in pairs(_eb_selectedTargets) do
					local p = P:FindFirstChild(pName)
					if p and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
						table.insert(targetList, p.Character.HumanoidRootPart)
					end
				end
				if #targetList > 0 then
					for _, tHRP in ipairs(targetList) do
						if not ExtremeBugModule.Enabled then break end
						hrp.CFrame = tHRP.CFrame * CFrame.new(math.random(-5,5), math.random(2,10), math.random(-5,5))
						R.Heartbeat:Wait()
					end
				else
					hrp.CFrame = CFrame.new(math.random(-500000,500000), math.random(50000,500000), math.random(-500000,500000))
					R.Heartbeat:Wait()
				end
			end
		end)
		hum.WalkSpeed = 1000; hum.JumpPower = 2000; hum.HipHeight = 150
	end
	function ExtremeBugModule.Stop()
		local ch = LP.Character
		if ch then
			local hum = ch:FindFirstChildOfClass("Humanoid"); local hrp = ch:FindFirstChild("HumanoidRootPart")
			if hum then hum.PlatformStand = false; hum:ChangeState(Enum.HumanoidStateType.GettingUp); hum.WalkSpeed = 16; hum.JumpPower = 50; hum.HipHeight = 0 end
			if hrp and ExtremeBugModule.OriginalCFrame then hrp.CFrame = ExtremeBugModule.OriginalCFrame end
		end
	end
	L.AddToggle(colRight, "Extreme Bug (Didactor)", false, function(v)
		ExtremeBugModule.Enabled = v
		if v then ExtremeBugModule.Start() else ExtremeBugModule.Stop() end
	end, "BindExtremeBug")

	L.AddSection(colRight, "DrFate + DrStrange Combo")
	local function executeDrFateStrangeCombo()
		local VIM = game:GetService("VirtualInputManager")
		local function getEv() return LP:FindFirstChild("startevent") end
		local function pressKey(keyCode)
			pcall(function()
				VIM:SendKeyEvent(true, keyCode, false, game); task.wait(0.12); VIM:SendKeyEvent(false, keyCode, false, game)
			end)
		end
		task.spawn(function()
			local ev = getEv()
			if not ev then Notify("startevent not found!", true); return end
			pcall(function() ev:FireServer("equipjutsu", "v", _dp_ReplicatedStorage.alljutsu.drfate.drfate2) end); task.wait(0.3)
			pcall(function() ev:FireServer("equipjutsu", "b", _dp_ReplicatedStorage.alljutsu.drstrange.strange2) end); task.wait(0.3)
			pcall(function() ev:FireServer("changekeybind", "v", "v") end); task.wait(0.2)
			pcall(function() ev:FireServer("changekeybind", "b", "b") end); task.wait(0.3)
			local char = LP.Character or LP.CharacterAdded:Wait()
			local root = char and char:FindFirstChild("HumanoidRootPart")
			if root then root.CFrame = CFrame.new(Vector3.new(root.Position.X, 9999999999999, root.Position.Z)) end
			task.wait(0.4); pressKey(Enum.KeyCode.V); task.wait(0.25); pressKey(Enum.KeyCode.B); task.wait(0.5)
			Notify("DrFate + DrStrange Combo executed! Keybinds V & B changed.", true)
		end)
	end
	L.AddKeybindRowOnly(colRight, "Bind: DrFate + DrStrange Combo (Sky TP)", "BindDrFateStrangeCombo", executeDrFateStrangeCombo)
	L.AddButton(colRight, "DrFate + DrStrange Combo (Sky TP)", executeDrFateStrangeCombo)

	L.AddSection(colRight, "Self Protection")
	L.AddToggle(colRight, "Self Anti-Lag Protection", true, function(v) DP.SetSelfAntiLag(v) end, nil)

	-- Anti-Lag (resumo: bloco completo herdado do 22 Hub)
	local AntiLag = {}
	local antiLagActive = false; local antiLagTargets = {}; local al_globalProtect = false
	local al_conns = {}; local al_rootConns = {}; local al_scanTimer = 0
	local LAG_MARTIAL_NAMES = {airbendstaff=true,puppetart=true,windstaff=true,puppetcontrol=true,puppet=true,airbending=true,serverlag=true,lagscript=true,destroyer=true,lagmodel=true,spammer=true,flood=true}
	local function al_safe(fn) local ok, r = pcall(fn); if ok then return r end end
	local function al_lowerName(obj) return string.lower(tostring(obj and obj.Name or "")) end
	local function al_hasTargets() return al_globalProtect or next(antiLagTargets) ~= nil end
	local function al_neutralizeBasePart(part)
		al_safe(function() part.CanCollide=false; part.CanTouch=false; part.CanQuery=false; part.Massless=true; part.AssemblyLinearVelocity=Vector3.zero; part.AssemblyAngularVelocity=Vector3.zero end)
	end
	local function al_destroyLagObj(obj)
		if not obj or not obj.Parent then return end
		if LP.Character and obj:IsDescendantOf(LP.Character) then return end
		al_safe(function()
			if obj:IsA("BasePart") then al_neutralizeBasePart(obj) end
			for _, d in ipairs(obj:GetDescendants()) do
				if d:IsA("LocalScript") or d:IsA("Script") then d.Disabled = true
				elseif d:IsA("BasePart") then al_neutralizeBasePart(d) end
			end
			obj:Destroy()
		end)
	end
	local function al_checkAndDestroy(obj)
		if not obj or not obj.Parent then return end
		if LP.Character and obj:IsDescendantOf(LP.Character) then return end
		local cam = workspace.CurrentCamera
		if cam and (obj == cam or obj:IsDescendantOf(cam)) then return end
		if obj:IsDescendantOf(LP) then return end
		local nl = al_lowerName(obj)
		if LAG_MARTIAL_NAMES[nl] then al_destroyLagObj(obj); return true end
		if obj:IsA("Attachment") and (nl == "puppetcontrol" or nl == "puppet" or nl:find("puppet")) then al_safe(function() obj:Destroy() end); return true end
		return false
	end
	local function al_scanAll()
		if not antiLagActive or not al_hasTargets() then return end
		for _, plr in ipairs(P:GetPlayers()) do
			if plr ~= LP and (al_globalProtect or antiLagTargets[string.lower(plr.Name)]) then
				local char = plr.Character
				if char then
					for _, c in ipairs(char:GetChildren()) do
						if LAG_MARTIAL_NAMES[al_lowerName(c)] then al_destroyLagObj(c) end
					end
				end
			end
		end
		local pp = workspace:FindFirstChild("projectileparent")
		if pp then
			for _, child in ipairs(pp:GetChildren()) do
				local base = string.lower(child.Name):match("^(.-)mouse$")
				if base and (al_globalProtect or antiLagTargets[base]) then
					for _, proj in ipairs(child:GetChildren()) do al_destroyLagObj(proj) end
				elseif LAG_MARTIAL_NAMES[al_lowerName(child)] then al_destroyLagObj(child) end
			end
		end
	end
	local function al_setupHooks()
		for _, c in ipairs(al_conns) do al_safe(function() c:Disconnect() end) end
		table.clear(al_conns)
		if not antiLagActive or not al_hasTargets() then return end
		table.insert(al_conns, workspace.DescendantAdded:Connect(function(obj) if antiLagActive then al_checkAndDestroy(obj) end end))
	end
	function AntiLag.SetTargets(list)
		antiLagTargets = {}
		if type(list) == "string" then
			for name in list:gmatch("([^,]+)") do
				name = name:gsub("^%s+",""):gsub("%s+$","")
				if name ~= "" then antiLagTargets[string.lower(name)] = true end
			end
		end
		if antiLagActive then al_setupHooks(); al_scanAll() end
	end
	function AntiLag.SetGlobal(on) al_globalProtect = on; if antiLagActive then al_setupHooks(); al_scanAll() end end
	function AntiLag.SetEnabled(on)
		if on then
			if antiLagActive then return true end
			antiLagActive = true
			table.insert(al_rootConns, R.Heartbeat:Connect(function(dt) if not antiLagActive then return end; al_scanTimer += dt; if al_scanTimer < 0.1 then return end; al_scanTimer = 0; al_scanAll() end))
			task.spawn(function() task.wait(0.2); if antiLagActive then al_setupHooks(); al_scanAll() end end)
		else
			if not antiLagActive then return true end
			antiLagActive = false
			for _, c in ipairs(al_conns) do al_safe(function() c:Disconnect() end) end
			for _, c in ipairs(al_rootConns) do al_safe(function() c:Disconnect() end) end
			table.clear(al_conns); table.clear(al_rootConns)
		end
		return true
	end

	L.AddSection(colRight, "Anti-Lag (Defense)")
	local _cbAntiLagDef = function(v) _ui_mainAntiLagOn = v; AntiLag.SetEnabled(v); _updateBlocker() end
	L.AddToggle(colRight, "Enable Anti-Lag (Defense)", true, _cbAntiLagDef, nil)
	_cbAntiLagDef(true)
	L.AddToggle(colRight, "Global Protection (All Players)", false, function(v) AntiLag.SetGlobal(v) end, nil)

	local _directCleanActive = false
	local _directBlacklist = {airbendstaff=true,puppetart=true,windstaff=true,puppetcontrol=true,puppet=true,airbending=true}
	local function _directClean()
		pcall(function()
			local char = LP.Character
			if char then
				for _, d in ipairs(char:GetDescendants()) do
					if d:IsA("Attachment") then
						local nl = d.Name:lower()
						if nl == "puppetcontrol" or nl == "puppet" then pcall(function() d:Destroy() end) end
					end
				end
			end
			local pp = workspace:FindFirstChild("projectileparent")
			if pp then
				local mf = pp:FindFirstChild(LP.Name .. "mouse")
				if mf then
					for _, proj in ipairs(mf:GetChildren()) do
						if _directBlacklist[proj.Name:lower()] then
							for _, s in ipairs(proj:GetDescendants()) do
								if s:IsA("LocalScript") or s:IsA("Script") then s.Disabled = true end
							end
							pcall(function() proj:Destroy() end)
						end
					end
				end
			end
		end)
	end
	local _cbAntiLagDireto = function(v)
		_directCleanActive = v; _updateBlocker()
		if v then
			task.spawn(function()
				while _directCleanActive do _directClean(); task.wait(0.1) end
			end)
		end
	end
	L.AddToggle(colRight, "Direct Anti-Lag (Own Projectiles)", true, _cbAntiLagDireto, nil)
	_cbAntiLagDireto(true)

	-- Kill Effects
	local _killEffectsActive = false; local _keConn = nil
	local function _cbKillEffects(v)
		_killEffectsActive = v
		if _keConn then pcall(function() _keConn:Disconnect() end); _keConn = nil end
		if v then
			local function nukeEffectsScript()
				pcall(function()
					local pl = LP
					if pl and pl:FindFirstChild("PlayerScripts") then
						local ef = pl.PlayerScripts:FindFirstChild("EFFECTS")
						if ef then ef:Destroy() end
					end
				end)
			end
			nukeEffectsScript()
			pcall(function()
				if LP and LP:FindFirstChild("PlayerScripts") then
					_keConn = LP.PlayerScripts.ChildAdded:Connect(function(c)
						if not _killEffectsActive then return end
						if c.Name == "EFFECTS" then task.defer(function() pcall(function() c:Destroy() end) end) end
					end)
				end
			end)
			task.spawn(function() while _killEffectsActive do nukeEffectsScript(); task.wait(1) end end)
		end
	end
	L.AddToggle(colRight, "Kill Effects (Anti-Lag)", false, _cbKillEffects, nil)
end
-- ===== FIM PARTE 9 =====-- ============================================================================
-- ===== PARTE 10/22 =====
-- ABA MOVEMENT (parte 1): Fly + Inf Jump + CFrame Speed + Celestial Flight
-- ============================================================================
local mColL, mColR = L.CreateColumns(pMove)

L.AddSection(mColL, "Movement")
L.AddToggle(mColL, "Enable Fly", false, function(v) MS.Fly = v end, "BindFly")
L.AddSlider(mColL, "Fly Speed", 10, 2000, 50, function(v) MS.FlySpeed = v end)
L.AddToggle(mColL, "Inf Jump (Infinite Jump)", false, function(v) MS.InfJump = v end, "BindInfJump")

-- CFrame Speed
do
	local CS = {Enabled = false, Speed = 60, NoStun = true, WallCheck = true}
	local rayParams = RaycastParams.new()
	rayParams.FilterType = Enum.RaycastFilterType.Exclude
	rayParams.RespectCanCollide = true
	local filteredChar
	local keyDirs = {
		{Enum.KeyCode.W, Vector3.new(0, 0, -1)}, {Enum.KeyCode.S, Vector3.new(0, 0, 1)},
		{Enum.KeyCode.A, Vector3.new(-1, 0, 0)}, {Enum.KeyCode.D, Vector3.new(1, 0, 0)},
	}
	local conn
	conn = R.Heartbeat:Connect(function(dt)
		if SU then conn:Disconnect(); return end
		if not CS.Enabled or not _G.HUB_INJECTED or MS.Fly or _G.FREECAM_ACTIVE then return end
		if U:GetFocusedTextBox() then return end
		local char = LP.Character
		local root = char and char:FindFirstChild("HumanoidRootPart")
		local hum = char and char:FindFirstChildOfClass("Humanoid")
		if not root or not hum or hum.Health <= 0 then return end
		if not CS.NoStun and (hum.PlatformStand or hum.WalkSpeed <= 0) then return end

		local dir = hum.MoveDirection
		dir = Vector3.new(dir.X, 0, dir.Z)
		if dir.Magnitude < 0.01 then
			local v = Vector3.zero
			for _, k in ipairs(keyDirs) do
				if U:IsKeyDown(k[1]) then v += k[2] end
			end
			if v == Vector3.zero then return end
			local rel = workspace.CurrentCamera.CFrame:VectorToWorldSpace(v)
			dir = Vector3.new(rel.X, 0, rel.Z)
			if dir.Magnitude < 0.01 then return end
			dir = dir.Unit
		end

		local step = math.min(dt, 0.1) * CS.Speed
		if CS.WallCheck then
			if filteredChar ~= char then
				filteredChar = char
				rayParams.FilterDescendantsInstances = {char}
			end
			if workspace:Raycast(root.Position, dir.Unit * (step + 1.5), rayParams) then return end
		end
		root.CFrame = root.CFrame + dir * step
	end)

	L.AddToggle(mColL, "CFrame Speed", false, function(v) CS.Enabled = v end, "BindCFrameSpeed")
	L.AddSlider(mColL, "CFrame Speed Value", 10, 500, CS.Speed, function(v) CS.Speed = v end)
	L.AddToggle(mColL, "CFrame: Move While Stunned", true, function(v) CS.NoStun = v end, nil)
	L.AddToggle(mColL, "CFrame: Wall Check", true, function(v) CS.WallCheck = v end, nil)
end

-- Celestial Flight
do
	local CF_CFG = {Speed = 150, Duration = 5}
	local CF = {Active = false, StartTime = 0, BV = nil, BG = nil, Tracks = {}}

	local function cfGetMouseAimPart()
		local pp = workspace:FindFirstChild("projectileparent")
		if not pp then return nil end
		return pp:FindFirstChild(LP.Name .. "mouse")
	end
	local function cfStopAllTracks()
		for _, tr in ipairs(CF.Tracks) do pcall(function() tr:Stop(0.15) end) end
		CF.Tracks = {}
	end
	local function cfPlayAnims(hum)
		cfStopAllTracks()
		local animSpecs = {
			{id = "rbxassetid://13197194894", priority = Enum.AnimationPriority.Action4},
			{id = "rbxassetid://8461421332",  priority = Enum.AnimationPriority.Action2},
			{id = "rbxassetid://8461403091",  priority = Enum.AnimationPriority.Action},
		}
		for _, spec in ipairs(animSpecs) do
			pcall(function()
				local anim = Instance.new("Animation"); anim.AnimationId = spec.id
				local tr = hum:LoadAnimation(anim)
				tr.Priority = spec.priority; tr.Looped = true; tr:Play(0.15)
				table.insert(CF.Tracks, tr)
				tr.Stopped:Connect(function()
					if CF.Active and tr and not tr.IsPlaying then
						task.delay(0.05, function() if CF.Active and tr and not tr.IsPlaying then tr:Play(0.15) end end)
					end
				end)
			end)
		end
	end
	local function cfStop()
		CF.Active = false; cfStopAllTracks()
		if CF.BV then pcall(function() CF.BV:Destroy() end); CF.BV = nil end
		if CF.BG then pcall(function() CF.BG:Destroy() end); CF.BG = nil end
		local char = LP.Character
		if char then
			local hum = char:FindFirstChildOfClass("Humanoid")
			if hum then hum.PlatformStand = false end
			local root = char:FindFirstChild("HumanoidRootPart")
			if root then
				local oldBV = root:FindFirstChild("CelestialBV"); if oldBV then oldBV:Destroy() end
				local oldBG = root:FindFirstChild("CelestialBG"); if oldBG then oldBG:Destroy() end
			end
		end
		pcall(function() T:Create(workspace.CurrentCamera, TweenInfo.new(0.8, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {FieldOfView = 70}):Play() end)
	end
	local function cfStart()
		if CF.Active or SU then return end
		local char = LP.Character; if not char then return end
		local root = char:FindFirstChild("HumanoidRootPart"); local hum = char:FindFirstChildOfClass("Humanoid")
		if not root or not hum then return end
		CF.Active = true; CF.StartTime = tick()
		local oldBV = root:FindFirstChild("CelestialBV"); if oldBV then oldBV:Destroy() end
		local oldBG = root:FindFirstChild("CelestialBG"); if oldBG then oldBG:Destroy() end
		pcall(function()
			local combat = char:FindFirstChild("combat")
			if combat and combat:FindFirstChild("update") then combat.update:FireServer("woosh") end
		end)
		local bv = Instance.new("BodyVelocity")
		bv.Name = "CelestialBV"; bv.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
		bv.Velocity = Vector3.new(0,0,0); bv.P = 5000; bv.Parent = root
		local bg = Instance.new("BodyGyro")
		bg.Name = "CelestialBG"; bg.MaxTorque = Vector3.new(math.huge, math.huge, math.huge)
		bg.P = 5000; bg.D = 500; bg.CFrame = root.CFrame; bg.Parent = root
		hum.PlatformStand = true; CF.BV, CF.BG = bv, bg
		cfPlayAnims(hum)
		pcall(function() T:Create(workspace.CurrentCamera, TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {FieldOfView = 80}):Play() end)
	end

	R.Heartbeat:Connect(function()
		if not CF.Active then return end
		if SU or not _G.HUB_INJECTED then cfStop(); return end
		local bv, bg = CF.BV, CF.BG
		if not bv or not bg then cfStop(); return end
		local char = LP.Character
		local root = char and char:FindFirstChild("HumanoidRootPart")
		if not root then cfStop(); return end
		if CF_CFG.Duration > 0 and (tick() - CF.StartTime >= CF_CFG.Duration) then cfStop(); return end
		local cam = workspace.CurrentCamera
		local dir
		local aimPart = cfGetMouseAimPart()
		if aimPart and aimPart.Position then
			local diff = aimPart.Position - root.Position
			dir = (diff.Magnitude > 2) and diff.Unit or cam.CFrame.LookVector
		else dir = cam.CFrame.LookVector end
		bv.Velocity = dir * CF_CFG.Speed
		bg.CFrame = CFrame.new(root.Position, root.Position + dir)
	end)
	LP.CharacterAdded:Connect(function() if CF.Active then cfStop() end end)

	L.AddSection(mColR, "Celestial Flight")
	L.AddTextBox(mColR, "Flight Speed", tostring(CF_CFG.Speed), function(v) local n = tonumber(v); if n and n > 0 then CF_CFG.Speed = n end end)
	L.AddTextBox(mColR, "Flight Duration (sec, 0=infinite)", tostring(CF_CFG.Duration), function(v) local n = tonumber(v); if n and n >= 0 then CF_CFG.Duration = n end end)
	MS.BindCelestialFlight = MS.BindCelestialFlight or "LeftAlt"
	L.AddKeybindRowOnly(mColR, "Bind: Celestial Flight", "BindCelestialFlight", function()
		if CF.Active then cfStop() else cfStart() end
	end)
end
-- ===== FIM PARTE 10 =====

-- ============================================================================
-- ===== PARTE 11/22 =====
-- ABA MOVEMENT (parte 2): Freecam + TPs + Fly/InfJump loops
-- ============================================================================
local ToggleFreecam, FreecamTeleport, FreecamCleanup
;(function()
	_G.FREECAM_ACTIVE = false
	local freecamConn = nil
	local originalCharCF = nil

	FreecamCleanup = function()
		if freecamConn then pcall(function() freecamConn:Disconnect() end); freecamConn = nil end
		_G.FREECAM_ACTIVE = false
		pcall(function() workspace.CurrentCamera.CameraType = Enum.CameraType.Custom end)
		pcall(function()
			local ch = LP.Character
			local hum = ch and ch:FindFirstChild("Humanoid")
			local root = ch and ch:FindFirstChild("HumanoidRootPart")
			if hum then hum.WalkSpeed = 16; hum.JumpPower = 50 end
			if root then
				if originalCharCF then root.CFrame = originalCharCF; originalCharCF = nil end
				root.Anchored = false
			end
		end)
		pcall(function() U.MouseBehavior = Enum.MouseBehavior.Default end)
		pcall(function() game:GetService("ContextActionService"):UnbindAction("StarFreecamSink") end)
	end
	_G.VoidHub_FreecamCleanup = FreecamCleanup

	FreecamTeleport = function()
		if not _G.FREECAM_ACTIVE then return end
		local cam = workspace.CurrentCamera
		local root = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
		if not root or not cam then return end
		originalCharCF = CFrame.new(cam.CFrame.Position + Vector3.new(0,3,0))
		if _G.VoidHubSyncFreecamToggle then pcall(function() _G.VoidHubSyncFreecamToggle() end) end
		if Tg["Enable Freecam"] then Tg["Enable Freecam"](false) end
	end

	ToggleFreecam = function(enable)
		if not enable then FreecamCleanup(); return end
		_G.FREECAM_ACTIVE = true
		local cam = workspace.CurrentCamera; if not cam then return end
		cam.CameraType = Enum.CameraType.Scriptable
		pcall(function()
			local ch = LP.Character
			local hum = ch and (ch:FindFirstChildOfClass("Humanoid") or ch:FindFirstChild("Humanoid"))
			local root = ch and ch:FindFirstChild("HumanoidRootPart")
			if root then
				originalCharCF = root.CFrame
				if hum then hum.WalkSpeed = 0; hum.JumpPower = 0 end
				root.AssemblyLinearVelocity = Vector3.zero; root.AssemblyAngularVelocity = Vector3.zero
				root.CFrame = CFrame.new(originalCharCF.Position.X, 9999999999999, originalCharCF.Position.Z)
				root.Anchored = true
				task.defer(function()
					if _G.FREECAM_ACTIVE and root and root.Parent then
						root.CFrame = CFrame.new(originalCharCF.Position.X, 9999999999999, originalCharCF.Position.Z)
						root.Anchored = true
					end
				end)
			end
		end)

		local cas = game:GetService("ContextActionService")
		local keysToSink = {}
		local allowed = {
			[Enum.KeyCode.W]=true,[Enum.KeyCode.A]=true,[Enum.KeyCode.S]=true,[Enum.KeyCode.D]=true,
			[Enum.KeyCode.Space]=true,[Enum.KeyCode.Q]=true,[Enum.KeyCode.LeftShift]=true,
			[Enum.KeyCode.RightShift]=true,[Enum.KeyCode.RightAlt]=true,
			[Enum.KeyCode.Slash]=true,[Enum.KeyCode.Escape]=true,
		}
		for _, k in ipairs(Enum.KeyCode:GetEnumItems()) do
			if not allowed[k] and k.Name ~= (MS.FreecamTPKey or "G") and k.Name ~= (MS.FreecamKey or "None")
				and k.Name ~= (MS.BindTPPlayer or "None") and k.Name ~= (MS.BindTPSky or "None")
				and k.Name ~= (MS.BindTPBack or "None") and k.Name ~= "Unknown" then
				table.insert(keysToSink, k)
			end
		end
		cas:BindActionAtPriority("StarFreecamSink", function(_, _, _)
			if U:GetFocusedTextBox() then return Enum.ContextActionResult.Pass end
			return Enum.ContextActionResult.Sink
		end, false, 3000, unpack(keysToSink))

		local camCF = cam.CFrame
		_G.SetFreecamCF = function(newCF) camCF = newCF end
		freecamConn = R.RenderStepped:Connect(function(dt)
			if not _G.HUB_INJECTED or SU then return end
			if SU or not _G.FREECAM_ACTIVE then return end
			local spd = (MS.FreecamSpeed or 80) * dt
			local uis = U
			local fwd = Vector3.new()
			if uis:IsKeyDown(Enum.KeyCode.W) then fwd = fwd + camCF.LookVector end
			if uis:IsKeyDown(Enum.KeyCode.S) then fwd = fwd - camCF.LookVector end
			if uis:IsKeyDown(Enum.KeyCode.A) then fwd = fwd - camCF.RightVector end
			if uis:IsKeyDown(Enum.KeyCode.D) then fwd = fwd + camCF.RightVector end
			if uis:IsKeyDown(Enum.KeyCode.Space) then fwd = fwd + Vector3.new(0,1,0) end
			if uis:IsKeyDown(Enum.KeyCode.Q) then fwd = fwd - Vector3.new(0,1,0) end
			if uis:IsKeyDown(Enum.KeyCode.LeftShift) then spd = spd * 3 end
			if fwd.Magnitude > 0 then camCF = camCF + fwd.Unit * spd end
			uis.MouseBehavior = Enum.MouseBehavior.LockCenter
			local delta = uis:GetMouseDelta()
			if delta.Magnitude > 0 then
				local pitch, yaw, roll = camCF:ToOrientation()
				local newYaw = yaw - math.rad(delta.X * 0.3)
				local newPitch = math.clamp(pitch - math.rad(delta.Y * 0.3), -math.rad(89), math.rad(89))
				camCF = CFrame.new(camCF.Position) * CFrame.fromOrientation(newPitch, newYaw, 0)
			end
			cam.CFrame = camCF
		end)
	end

	U.InputBegan:Connect(function(input, gp)
		if not _G.HUB_INJECTED or SU then return end
		if gp or SU then return end
		if input.UserInputType == Enum.UserInputType.Keyboard then
			if input.KeyCode.Name == (MS.FreecamTPKey or "G") then FreecamTeleport() end
		end
	end)
end)()

L.AddSection(mColR, "Free Cam")
L.AddToggle(mColR, "Enable Freecam", false, function(v) ToggleFreecam(v) end, "FreecamKey")
_G.VoidHubSyncFreecamToggle = function()
	if L.BindHandlers and L.BindHandlers["FreecamKey"] then
		if Tg["Enable Freecam"] then Tg["Enable Freecam"](false) end
	else ToggleFreecam(false) end
end
L.AddSlider(mColR, "Freecam Speed", 10, 500, MS.FreecamSpeed or 80, function(v) MS.FreecamSpeed = v end)
L.AddButton(mColR, "Teleport to Freecam", function() FreecamTeleport() end)
L.AddKeybindRowOnly(mColR, "Bind: Teleport to Freecam", "FreecamTPKey", function() if FreecamTeleport then FreecamTeleport() end end)

-- TPs
L.AddSection(mColL, "Fast Teleports")
L.AddToggle(mColL, "Ctrl + Click TP", false, function(v) MS.CtrlClickTP = v end, nil)

local lastPos = nil
L.AddKeybindRowOnly(mColR, "Teleport to Sky", "BindTPSky", function()
	local root = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
	if root then lastPos = root.CFrame; root.CFrame = root.CFrame + Vector3.new(0, 10000000, 0) end
end)
L.AddKeybindRowOnly(mColR, "Return to previous location", "BindTPBack", function()
	local root = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
	if root and lastPos then root.CFrame = lastPos end
end)

local tpTargetName = ""
L.AddTextBox(mColR, "Player Name (min 3 chars)", "Enter name here...", function(v) tpTargetName = v end)
local shiftTargetIdx = 1
local tpTargets = {}
L.AddKeybindRowOnly(mColR, "TP to Player", "BindTPPlayer", function()
	local p = nil
	if tpTargetName and string.len(tpTargetName) >= 3 then
		local lowerName = string.lower(tpTargetName)
		for _, v in pairs(P:GetPlayers()) do
			if v ~= LP and string.sub(string.lower(v.Name), 1, string.len(lowerName)) == lowerName then p = v; break end
		end
		if not p then Notify("Player not found!", true); return end
	elseif #tpTargets > 0 and tpTargets[shiftTargetIdx] then p = tpTargets[shiftTargetIdx] end
	if p then
		local pRoot = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
		if pRoot then
			if _G.FREECAM_ACTIVE and _G.SetFreecamCF then
				local cam = workspace.CurrentCamera
				if cam then
					cam.CameraType = Enum.CameraType.Scriptable
					_G.SetFreecamCF(pRoot.CFrame * CFrame.new(0,0,10))
					cam.CFrame = pRoot.CFrame * CFrame.new(0,0,10)
					Notify("Freecam teleported to " .. p.Name, true)
				end
			else
				local root = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
				if root then root.CFrame = pRoot.CFrame * CFrame.new(0,0,3); Notify("Teleported to " .. p.Name, true) end
			end
		end
	end
end)

U.InputBegan:Connect(function(i, gp)
	if not _G.HUB_INJECTED or SU then return end
	if gp or SU then return end
	if i.KeyCode == Enum.KeyCode.RightShift then
		tpTargets = {}
		for _, p in pairs(P:GetPlayers()) do
			if p ~= LP and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then table.insert(tpTargets, p) end
		end
		if #tpTargets == 0 then return end
		shiftTargetIdx = shiftTargetIdx + 1
		if shiftTargetIdx > #tpTargets then shiftTargetIdx = 1 end
		local hud = SG:FindFirstChild("TPTargetHUD")
		if hud then hud:Destroy() end
		hud = Instance.new("TextLabel", SG)
		hud.Name = "TPTargetHUD"; hud.Size = UDim2.new(0,300,0,40); hud.Position = UDim2.new(0.5,-150,0,10)
		hud.BackgroundColor3 = Color3.fromRGB(15,15,15); hud.BackgroundTransparency = 0.3
		hud.TextColor3 = Color3.fromRGB(255,255,255); hud.Font = Enum.Font.GothamBold; hud.TextSize = 14; hud.Visible = false
		Instance.new("UICorner", hud).CornerRadius = UDim.new(0,8)
		local target = tpTargets[shiftTargetIdx]
		if target then hud.Text = "Target: " .. target.Name; hud.Visible = true; task.delay(2, function() if hud and hud.Parent then hud:Destroy() end end) end
		return
	end
end)

-- Inf Jump + Fly loops
U.JumpRequest:Connect(function()
	if not _G.HUB_INJECTED or SU then return end
	if MS.InfJump and not MS.Fly then
		local char = LP.Character
		if char and char:FindFirstChildOfClass("Humanoid") then char:FindFirstChildOfClass("Humanoid"):ChangeState(Enum.HumanoidStateType.Jumping) end
	end
end)

local isFlying_hub, bgFly_hub, bvFly_hub = false, nil, nil
local function ToggleFly_Hub(state)
	if SU then return end
	isFlying_hub = state
	local char = LP.Character; if not char then return end
	if isFlying_hub then
		local root = char:FindFirstChild("HumanoidRootPart"); if not root then return end
		bgFly_hub = Instance.new("BodyGyro", root)
		bgFly_hub.P = 9e4; bgFly_hub.MaxTorque = Vector3.new(9e9,9e9,9e9); bgFly_hub.CFrame = root.CFrame
		bvFly_hub = Instance.new("BodyVelocity", root)
		bvFly_hub.Velocity = Vector3.new(0,0,0); bvFly_hub.MaxForce = Vector3.new(9e9,9e9,9e9)
		if char:FindFirstChildOfClass("Humanoid") then char:FindFirstChildOfClass("Humanoid").PlatformStand = true end
		R:BindToRenderStep("StarHubFly", 2001, function()
			if not isFlying_hub or SU then return end
			local cam = workspace.CurrentCamera; if not cam then return end
			local moveDir = Vector3.new(0,0,0)
			if U:IsKeyDown(Enum.KeyCode.W) then moveDir = moveDir + cam.CFrame.LookVector end
			if U:IsKeyDown(Enum.KeyCode.S) then moveDir = moveDir - cam.CFrame.LookVector end
			if U:IsKeyDown(Enum.KeyCode.A) then moveDir = moveDir - cam.CFrame.RightVector end
			if U:IsKeyDown(Enum.KeyCode.D) then moveDir = moveDir + cam.CFrame.RightVector end
			if U:IsKeyDown(Enum.KeyCode.Space) then moveDir = moveDir + Vector3.new(0,1,0) end
			if moveDir.Magnitude > 0 then moveDir = moveDir.Unit end
			bvFly_hub.Velocity = moveDir * (MS.FlySpeed or 50)
			bgFly_hub.CFrame = cam.CFrame
		end)
	else
		if bgFly_hub then bgFly_hub:Destroy() end
		if bvFly_hub then bvFly_hub:Destroy() end
		R:UnbindFromRenderStep("StarHubFly")
		if char:FindFirstChildOfClass("Humanoid") then char:FindFirstChildOfClass("Humanoid").PlatformStand = false end
	end
end
local _lastFlyState = false
R.Heartbeat:Connect(function()
	if not _G.HUB_INJECTED or SU then return end
	local curState = MS.Fly and true or false
	if curState ~= _lastFlyState then _lastFlyState = curState; ToggleFly_Hub(curState) end
end)

Mouse.Button1Down:Connect(function()
	if MS.CtrlClickTP and U:IsKeyDown(Enum.KeyCode.LeftControl) then
		local char = LP.Character
		if char and char:FindFirstChild("HumanoidRootPart") and Mouse.Hit then
			char.HumanoidRootPart.CFrame = CFrame.new(Mouse.Hit.Position + Vector3.new(0,3,0))
		end
	end
end)
-- ===== FIM PARTE 11 =====

-- ============================================================================
-- ===== PARTE 12/22 =====
-- ABA VISUALS (parte 1): Hide 7kg (genkaiList + GetGenkaiImage + ToggleHideSkillsLogic + Spoof_RenderLoop + UI)
-- ============================================================================
local genkaiList = {"Akuma", "Bankai-Akuma", "Sengoku", "Renshiki", "Dokei", "Xeno-Dokei", "Minakaze", "Snakeman", "Shindai-Akuma"}

do
	local alljutsu = game:GetService("ReplicatedStorage"):FindFirstChild("alljutsu")

	task.spawn(function()
		if not _G.HUB_INJECTED then repeat task.wait(1) until _G.HUB_INJECTED or SU end
		if SU then return end
		if alljutsu then
			table.clear(genkaiList)
			for _, v in pairs(alljutsu:GetChildren()) do
				if v:IsA("Folder") then
					local n = v.Name:lower()
					local isElement = false
					local exactElements = {"flame","water","lightning","wind","stone","acid","cement","shiver","chaos","order","prism","blood","wood","ice","storm","nature","yin","yang","gale","fire","combustion","combustation","gilga"}
					local partialJunk = {"style","boss","tailbeast","drop","scroll","race","sub","companion","spirit","art","ninja","tool","weapon","taijutsu","custombeast","gingerbread","jinspow","inuzuka","shirogane"}
					for _, e in ipairs(exactElements) do if n == e then isElement = true; break end end
					if not isElement then for _, j in ipairs(partialJunk) do if n:find(j) then isElement = true; break end end end
					if not isElement then
						local hasRealName = false
						local realNameVal = ""
						for _, d in ipairs(v:GetChildren()) do
							if d.Name == "REALNAME" then
								hasRealName = true
								if d:IsA("StringValue") and d.Value ~= "" then realNameVal = d.Value end
								break
							end
						end
						if hasRealName then
							local display = (realNameVal ~= "") and realNameVal or v.Name
							if (display == "Indra-Akuma" or display == "Indra Akuma") and n:find("purple") then display = "Indra Akuma Purple" end
							if (display == "Kamaki-Akuma" or display == "Kamaki Akuma") and n:find("inferno") then display = "Kamaki Inferno" end
							table.insert(genkaiList, display)
							if not _G.GenkaiNameToFolder then _G.GenkaiNameToFolder = {} end
							_G.GenkaiNameToFolder[display] = v.Name
						end
					end
				end
			end
			local hash, res = {}, {}
			for _, v in ipairs(genkaiList) do if not hash[v] then res[#res+1] = v; hash[v] = true end end
			table.clear(genkaiList); for _, v in ipairs(res) do table.insert(genkaiList, v) end
			table.sort(genkaiList)
		end
	end)

	_G.GetGenkaiImage = function(genkaiName, skillIndex)
		if not alljutsu then return nil end
		local folderName = _G.GenkaiNameToFolder and _G.GenkaiNameToFolder[genkaiName] or genkaiName
		local folder = alljutsu:FindFirstChild(folderName)
		if not folder then return nil end
		local skills = {}
		for _, v in ipairs(folder:GetChildren()) do
			local n = v.Name:lower()
			local isLixo = false
			local exact_match = {"rock","part","spin","sek","cantspin","firefistexplosion","dragon","slice","water","ss","tclick","slice2","shockwave","dodge","c1","kamuieffec","trees","imperial","maskelement","masklightning","m1","m2","inferno2old","inferno4","draw","old","big","big1","big2","dog","giant","crow","deflect","susanooslice","pentagram","tp","plat","punch","punchb","arm1","arm2","lavpillar2","lavapillar2","lavapillar3","clickpart","mudslideb","circle","fabrik","paths","dim","kamuishur","cooldownsus","susanooarrow","bookfly","hoverthing","sandcoffinb","sandconffinc","sarachi4","sarachi5","yasaka","yasaka2","sarachig4","sarachig5","ashcloud2","ashbulletsb","sand","cylinder","rock2","puppet","equip","guitarrrr","snakeposion","spiderweb1","tynmisskin","nothing12","nothing13","gale","fire","combustation","gilga","azim4","borumakitp","tpclick","codegaidentp","rotationdodge","kamuieffect","staff","horseman2npc","kojipunch","kojipunchb","kagokutp","pathsofpain","ce","mesh","horns"}
			local partial_match = {"realname","maxlevel","img","stats","lvl","req","kg","cost","drain","price","limited","combat","m1s","qspec","espec","spec","portal","specskin","poison","c2","c3","c4","c5","c6","c7","mode","susanoo","spirit","activation","weapon","form","companion","pet","fghvbn","chipbag","particle","movemodel","gomugomu","isboss","isdungeon"}
			for _, lixo in ipairs(exact_match) do if n == lixo then isLixo = true; break end end
			if not isLixo then for _, lixo in ipairs(partial_match) do if n:find(lixo) then isLixo = true; break end end end
			if not isLixo then table.insert(skills, v) end
		end
		table.sort(skills, function(a, b) return a.Name:lower() < b.Name:lower() end)
		local s = skills[skillIndex]; if not s then return nil end
		local function InspectObj(obj)
			if not obj then return "" end
			if obj:IsA("Tool") and obj:FindFirstChild("TextureId") and obj.TextureId ~= "" then return obj.TextureId end
			if (obj:IsA("ImageLabel") or obj:IsA("ImageButton")) and obj.Image ~= "" and not obj.Image:find("rbxassetid://0") then return obj.Image end
			if obj:IsA("StringValue") and (obj.Name:lower() == "icon" or obj.Name:lower() == "image" or obj.Name:lower() == "id") and obj.Value ~= "" then return obj.Value end
			if (obj:IsA("Texture") or obj:IsA("Decal")) and obj.Texture ~= "" then return obj.Texture end
			for _, desc in ipairs(obj:GetDescendants()) do
				local res = InspectObj(desc); if res ~= "" then return res end
			end
			return ""
		end
		local img = InspectObj(s)
		return (img ~= "" and img) or nil
	end

	local bloodlinesOcultos = {}
	local ocultarActivo = false
	local coverInitialized = false
	local function ocultarBloodlinesUI()
		local lplr = LP
		local playerGui = lplr:FindFirstChild("PlayerGui"); if not playerGui then return end
		for _, screenGui in ipairs(playerGui:GetChildren()) do
			if screenGui:IsA("ScreenGui") then
				for _, obj in ipairs(screenGui:GetDescendants()) do
					if obj:IsA("ImageButton") or obj:IsA("ImageLabel") then
						local nombre = obj.Name:lower()
						if nombre == "v" or nombre == "b" or nombre == "n" or nombre == "slotv" or nombre == "slotb" or nombre == "slotn"
							or nombre == "bloodline1" or nombre == "bloodline2" or nombre == "bloodline3"
							or (nombre:find("blood") and (nombre:find("1") or nombre:find("2") or nombre:find("3"))) then
							if not bloodlinesOcultos[obj] then
								bloodlinesOcultos[obj] = true
								if not obj:GetAttribute("ImgOriginal") then obj:SetAttribute("ImgOriginal", obj.Image) end
								obj.Image = "http://www.roblox.com/asset/?id=4855243579"
								obj.ImageColor3 = Color3.new(1,1,1)
								obj:GetPropertyChangedSignal("Image"):Connect(function()
									if ocultarActivo and obj:GetAttribute("ImgOriginal") then obj.Image = "http://www.roblox.com/asset/?id=4855243579" end
								end)
							end
						end
					end
				end
			end
		end
	end

	_G.ToggleHideSkillsLogic = function(state)
		ocultarActivo = state
		if not coverInitialized then
			coverInitialized = true
			R.RenderStepped:Connect(function()
				if not _G.HUB_INJECTED or SU then return end
				if not ocultarActivo then return end
				local statz = LP:FindFirstChild("statz")
				if statz then
					local keys = statz:FindFirstChild("keys")
					if keys then
						for _, letra in ipairs({"v","b","n"}) do
							local k = keys:FindFirstChild(letra)
							if k and k:FindFirstChild("cooldown") and k.cooldown.Value > 0 then k.cooldown.Value = 0 end
						end
					end
				end
			end)
			LP:WaitForChild("PlayerGui").ChildAdded:Connect(function(child)
				if child:IsA("ScreenGui") then task.wait(0.3); if ocultarActivo then ocultarBloodlinesUI() end end
			end)
			LP.CharacterAdded:Connect(function() task.wait(1); if ocultarActivo then ocultarBloodlinesUI() end end)
		end
		if ocultarActivo then ocultarBloodlinesUI()
		else
			for obj, _ in pairs(bloodlinesOcultos) do
				if obj and obj.Parent and obj:GetAttribute("ImgOriginal") then obj.Image = obj:GetAttribute("ImgOriginal") end
			end
			table.clear(bloodlinesOcultos)
			if _G.RestoreAllVisualsToNormal then pcall(function() _G.RestoreAllVisualsToNormal() end) end
		end
	end
end

-- UI Visuals 1
local vColL, vColR = L.CreateColumns(pVis)

L.AddSection(vColL, "Ocultar / Esconder")
L.AddToggle(vColL, "Cover 7kg (Esconder Slots)", false, function(v)
	MS.Cover7kg = v
	if _G.ToggleHideSkillsLogic then _G.ToggleHideSkillsLogic(v) end
end, "BindCover7kg")

L.AddSection(vColL, "Camuflar Genkais (Visual)")
L.AddDropdownList(vColL, "Escolha a Genkai:", genkaiList, "Akuma", function(v) MS.SelectedGenkai = v end)
local skillList = {"1ª Skill", "2ª Skill", "3ª Skill"}
L.AddDropdownList(vColL, "Qual Skill?", skillList, "1ª Skill", function(v) MS.SelectedSkill = v end)
local slotsList = {"V", "B", "N"}
L.AddDropdownList(vColL, "Slot do Teclado:", slotsList, "V", function(v) MS.SelectedSlot = v end)

L.AddToggle(vColL, "Ativar Camuflagem Visual", false, function(v)
	if not v then
		if _G.Spoof_RenderLoop then pcall(function() _G.Spoof_RenderLoop:Disconnect() end); _G.Spoof_RenderLoop = nil end
		if _G.RestoreAllVisualsToNormal then pcall(function() _G.RestoreAllVisualsToNormal() end) end
		_G.FakeSkillImages = {}
		return
	end
	local skillIndex = 1
	if MS.SelectedSkill == "2ª Skill" then skillIndex = 2
	elseif MS.SelectedSkill == "3ª Skill" then skillIndex = 3 end
	local genkai = MS.SelectedGenkai or "Akuma"
	local slotChar = string.upper(MS.SelectedSlot or "V")
	if _G.GetGenkaiImage then
		local img = _G.GetGenkaiImage(genkai, skillIndex)
		if img and img ~= "" then
			if not _G.FakeSkillImages then _G.FakeSkillImages = {} end
			_G.FakeSkillImages[slotChar] = img
			if _G.Spoof_RenderLoop then pcall(function() _G.Spoof_RenderLoop:Disconnect() end) end
			_G.StartSpoofRenderLoop = function()
				if _G.Spoof_RenderLoop then pcall(function() _G.Spoof_RenderLoop:Disconnect() end) end
				local _acc = 0
				_G.Spoof_RenderLoop = R.RenderStepped:Connect(function(dt)
					_acc += dt; if _acc < 0.033 then return end; _acc = 0
					local pg_loop = LP:FindFirstChild("PlayerGui"); if not pg_loop then return end
					for slotName, fakeImg in pairs(_G.FakeSkillImages) do
						local slots = {}
						pcall(function() table.insert(slots, pg_loop.Main.ingame.keys:FindFirstChild(slotName)) end)
						pcall(function() table.insert(slots, pg_loop.Main.ingame.Menu.MovesetsTab:FindFirstChild(slotName)) end)
						for _, slot in ipairs(slots) do
							if slot then
								if slot:IsA("ImageLabel") or slot:IsA("ImageButton") then
									slot.ImageTransparency = 1
									local fakeChild = slot:FindFirstChild("VoidFakeImage")
									if not fakeChild then
										fakeChild = Instance.new("ImageLabel", slot)
										fakeChild.Name = "VoidFakeImage"
										fakeChild.Size = UDim2.new(1.0,0,0.8935,0); fakeChild.Position = UDim2.new(0,0,0.054,0)
										fakeChild.BackgroundTransparency = 1; fakeChild.ZIndex = 1
									end
									fakeChild.Image = fakeImg; fakeChild.ImageColor3 = Color3.new(1,1,1); fakeChild.ImageTransparency = 0
								end
								for _, child in pairs(slot:GetChildren()) do
									if child.Name == "VoidFakeImage" then continue end
									if fakeImg and fakeImg ~= "" then
										if child:IsA("ImageLabel") or child:IsA("ImageButton") then
											local n = child.Name:lower()
											if not n:match("cool") and not n:match("time") and not n:match("cd") and not n:match("count") then child.ImageTransparency = 1 end
										elseif child:IsA("TextLabel") then child.TextTransparency = 1; child.TextStrokeTransparency = 1 end
									end
								end
							end
						end
					end
				end)
			end
			_G.StartSpoofRenderLoop()
		end
	end
end, "SpoofSkillsKey")

local taijutsuSlots = {"R","T","Y","F","G","H"}
L.AddDropdownList(vColL, "Slot do Element/7kg:", taijutsuSlots, "H", function(v) MS.SelectedTaijutsuSlot = v end)
local elementVisuals = {"Jiso Seishin (Fist)", "Apollo Sabaku (Sand)"}
L.AddDropdownList(vColL, "Visual da Camuflagem:", elementVisuals, "Jiso Seishin (Fist)", function(v)
	MS.Selected7kgVisual = v
	local targetSlot = MS.SelectedTaijutsuSlot or "H"
	if _G.FakeSkillImages and _G.FakeSkillImages[targetSlot] then
		_G.FakeSkillImages[targetSlot] = (v == "Apollo Sabaku (Sand)") and "rbxassetid://8164794796" or "rbxassetid://8036134281"
	end
end)
L.AddToggle(vColL, "Camuflar 7kg element slot", false, function(v)
	if not _G.FakeSkillImages then _G.FakeSkillImages = {} end
	local targetSlot = MS.SelectedTaijutsuSlot or "H"
	if not v then
		_G.FakeSkillImages[targetSlot] = nil
		if _G.RestoreAllVisualsToNormal then pcall(function() _G.RestoreAllVisualsToNormal() end) end
		local hasAny = false; for k, img in pairs(_G.FakeSkillImages) do hasAny = true; break end
		if not hasAny and _G.Spoof_RenderLoop then pcall(function() _G.Spoof_RenderLoop:Disconnect() end); _G.Spoof_RenderLoop = nil end
		return
	end
	local selectedVisual = MS.Selected7kgVisual or "Jiso Seishin (Fist)"
	local visualID = (selectedVisual == "Apollo Sabaku (Sand)") and "rbxassetid://8164794796" or "rbxassetid://8036134281"
	_G.FakeSkillImages[targetSlot] = visualID
	if not _G.StartSpoofRenderLoop then
		_G.StartSpoofRenderLoop = function()
			if _G.Spoof_RenderLoop then pcall(function() _G.Spoof_RenderLoop:Disconnect() end) end
			local _acc = 0
			_G.Spoof_RenderLoop = R.RenderStepped:Connect(function(dt)
				_acc += dt; if _acc < 0.033 then return end; _acc = 0
				local pg_loop = LP:FindFirstChild("PlayerGui"); if not pg_loop then return end
				for slotName, fakeImg in pairs(_G.FakeSkillImages) do
					local slots = {}
					pcall(function() table.insert(slots, pg_loop.Main.ingame.keys:FindFirstChild(slotName)) end)
					pcall(function() table.insert(slots, pg_loop.Main.ingame.Menu.MovesetsTab:FindFirstChild(slotName)) end)
					for _, slot in ipairs(slots) do
						if slot then
							if slot:IsA("ImageLabel") or slot:IsA("ImageButton") then
								slot.ImageTransparency = 1
								local fakeChild = slot:FindFirstChild("VoidFakeImage")
								if not fakeChild then
									fakeChild = Instance.new("ImageLabel", slot)
									fakeChild.Name = "VoidFakeImage"
									fakeChild.Size = UDim2.new(1.0,0,0.8935,0); fakeChild.Position = UDim2.new(0,0,0.054,0)
									fakeChild.BackgroundTransparency = 1; fakeChild.ZIndex = 1
								end
								fakeChild.Image = fakeImg; fakeChild.ImageColor3 = Color3.new(1,1,1); fakeChild.ImageTransparency = 0
							end
							for _, child in pairs(slot:GetChildren()) do
								if child.Name == "VoidFakeImage" then continue end
								if fakeImg and fakeImg ~= "" then
									if child:IsA("GuiObject") and not child:IsA("TextLabel") and child.Name ~= "Bind" then
										local n = child.Name:lower()
										if not n:match("cool") and not n:match("time") and not n:match("cd") and not n:match("count") then
											if child.BackgroundColor3 == Color3.new(1,1,1) then child.BackgroundTransparency = 1 end
										end
									end
									if child:IsA("ImageLabel") or child:IsA("ImageButton") then
										local n = child.Name:lower()
										if not n:match("cool") and not n:match("time") and not n:match("cd") and not n:match("count") then child.ImageTransparency = 1
										else child.ZIndex = 4 end
									elseif child:IsA("Frame") then child.Visible = true; child.ZIndex = 4 end
								end
								if child:IsA("TextLabel") then
									local n = child.Name:lower()
									if not n:match("cool") and not n:match("time") and not n:match("cd") and not n:match("count") then
										if not tonumber(child.Text) then
											child.Text = string.upper(slotName); child.TextTransparency = 0; child.TextStrokeTransparency = 0; child.ZIndex = 5
										end
									else child.ZIndex = 5 end
								end
							end
						end
					end
				end
			end)
		end
	end
	_G.StartSpoofRenderLoop()
end, "BindSpoofTaijutsu")

L.AddButton(vColL, "RESETAR TODOS OS VISUAIS E CAMUFLAGENS", function()
	if _G.Spoof_RenderLoop then pcall(function() _G.Spoof_RenderLoop:Disconnect() end); _G.Spoof_RenderLoop = nil end
	_G.FakeSkillImages = {}
	MS.Cover7kg = false
	if _G.ToggleHideSkillsLogic then pcall(function() _G.ToggleHideSkillsLogic(false) end) end
	if _G.RestoreAllVisualsToNormal then pcall(function() _G.RestoreAllVisualsToNormal() end) end
end)
-- ===== FIM PARTE 12 =====-- ============================================================================
-- ===== PARTE 13/22 =====
-- ABA VISUALS (parte 2): Color Changer + Fullbright + FPS Boost
-- ============================================================================
L.AddSection(vColR, "Character Color Palette")

local function sendColor(cmd, r, g, b)
	if LP:FindFirstChild("startevent") and not SU then
		LP.startevent:FireServer(cmd, string.format("%.2f,%.2f,%.2f", r/255, g/255, b/255))
	end
end

;(function()
	local cpCurH, cpCurS, cpCurV = 0, 1, 1
	local ColorPickerFrame = Instance.new("Frame", vColR)
	ColorPickerFrame.Size = UDim2.new(1, -10, 0, 260)
	ColorPickerFrame.BackgroundTransparency = 1

	local SVBox = Instance.new("TextButton", ColorPickerFrame)
	SVBox.Size = UDim2.new(1, -96, 0, 160)
	SVBox.Position = UDim2.new(0, 12, 0, 12)
	SVBox.AutoButtonColor = false
	SVBox.Text = ""
	SVBox.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
	Instance.new("UICorner", SVBox).CornerRadius = UDim.new(0, 4)

	local whiteG = Instance.new("Frame", SVBox)
	whiteG.Size = UDim2.new(1,0,1,0); whiteG.BackgroundColor3 = Color3.fromRGB(255,255,255)
	Instance.new("UICorner", whiteG).CornerRadius = UDim.new(0,4)
	local wg = Instance.new("UIGradient", whiteG)
	wg.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0,0), NumberSequenceKeypoint.new(1,1)})

	local blackG = Instance.new("Frame", SVBox)
	blackG.Size = UDim2.new(1,0,1,0); blackG.BackgroundColor3 = Color3.fromRGB(0,0,0)
	Instance.new("UICorner", blackG).CornerRadius = UDim.new(0,4)
	local bg = Instance.new("UIGradient", blackG)
	bg.Rotation = 90
	bg.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0,1), NumberSequenceKeypoint.new(1,0)})

	local svCursor = Instance.new("Frame", SVBox)
	svCursor.Size = UDim2.new(0,10,0,10); svCursor.BackgroundColor3 = Color3.fromRGB(255,255,255); svCursor.ZIndex = 2
	Instance.new("UICorner", svCursor).CornerRadius = UDim.new(1,0)
	Instance.new("UIStroke", svCursor).Color = Color3.fromRGB(0,0,0)

	local HueBar = Instance.new("TextButton", ColorPickerFrame)
	HueBar.Size = UDim2.new(0, 26, 0, 160)
	HueBar.Position = UDim2.new(1, -76, 0, 12)
	HueBar.AutoButtonColor = false
	HueBar.Text = ""
	Instance.new("UICorner", HueBar).CornerRadius = UDim.new(0, 4)
	local hGrad = Instance.new("UIGradient", HueBar)
	hGrad.Rotation = 90
	hGrad.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(255,0,0)),
		ColorSequenceKeypoint.new(0.16, Color3.fromRGB(255,255,0)),
		ColorSequenceKeypoint.new(0.33, Color3.fromRGB(0,255,0)),
		ColorSequenceKeypoint.new(0.5, Color3.fromRGB(0,255,255)),
		ColorSequenceKeypoint.new(0.66, Color3.fromRGB(0,0,255)),
		ColorSequenceKeypoint.new(0.83, Color3.fromRGB(150,0,255)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(255,0,0)),
	})
	local hCursor = Instance.new("Frame", HueBar)
	hCursor.Size = UDim2.new(1,6,0,6); hCursor.Position = UDim2.new(0,-3,0,0)
	hCursor.BackgroundColor3 = Color3.fromRGB(255,255,255); hCursor.ZIndex = 2
	Instance.new("UIStroke", hCursor).Color = Color3.fromRGB(0,0,0)

	local ColPrev = Instance.new("Frame", ColorPickerFrame)
	ColPrev.Size = UDim2.new(0, 30, 0, 160)
	ColPrev.Position = UDim2.new(1, -42, 0, 12)
	Instance.new("UICorner", ColPrev).CornerRadius = UDim.new(0, 4)
	Instance.new("UIStroke", ColPrev).Color = C.Stroke

	local inputContainer = Instance.new("Frame", ColorPickerFrame)
	inputContainer.Size = UDim2.new(1, -24, 0, 32)
	inputContainer.Position = UDim2.new(0, 12, 0, 180)
	inputContainer.BackgroundTransparency = 1

	local function CreateRGBBox(name, posX)
		local box = Instance.new("TextBox", inputContainer)
		box.Size = UDim2.new(0.33, -4, 1, 0)
		box.Position = UDim2.new(posX, 0, 0, 0)
		box.BackgroundTransparency = 1
		box.BackgroundColor3 = C.Bg
		box.Font = Enum.Font.GothamMedium; box.TextSize = 12
		box.TextColor3 = C.Text
		box.PlaceholderText = name
		Instance.new("UICorner", box).CornerRadius = UDim.new(0, 4)
		local stroke = Instance.new("UIStroke", box)
		stroke.Color = C.Stroke; stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border; stroke.Thickness = 1
		return box
	end
	local rBox = CreateRGBBox("R", 0)
	local gBox = CreateRGBBox("G", 0.33)
	local bBox = CreateRGBBox("B", 0.66)

	local function UpdateColorRender()
		local finalCol = Color3.fromHSV(cpCurH, cpCurS, cpCurV)
		SVBox.BackgroundColor3 = Color3.fromHSV(cpCurH, 1, 1)
		ColPrev.BackgroundColor3 = finalCol
		svCursor.Position = UDim2.new(cpCurS, -5, 1-cpCurV, -5)
		hCursor.Position = UDim2.new(0, -3, cpCurH, -3)
		rBox.Text = tostring(math.floor(finalCol.R * 255))
		gBox.Text = tostring(math.floor(finalCol.G * 255))
		bBox.Text = tostring(math.floor(finalCol.B * 255))
	end
	UpdateColorRender()

	local function OnRGBFocusLost()
		local r = math.clamp(tonumber(rBox.Text) or 255, 0, 255)
		local g = math.clamp(tonumber(gBox.Text) or 255, 0, 255)
		local b = math.clamp(tonumber(bBox.Text) or 255, 0, 255)
		cpCurH, cpCurS, cpCurV = Color3.fromRGB(r, g, b):ToHSV()
		UpdateColorRender()
	end
	rBox.FocusLost:Connect(OnRGBFocusLost)
	gBox.FocusLost:Connect(OnRGBFocusLost)
	bBox.FocusLost:Connect(OnRGBFocusLost)

	local dragSV, dragH = false, false
	SVBox.InputBegan:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 then dragSV=true end end)
	HueBar.InputBegan:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 then dragH=true end end)
	U.InputEnded:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 then dragSV=false; dragH=false end end)
	U.InputChanged:Connect(function(i)
		if i.UserInputType==Enum.UserInputType.MouseMovement then
			if dragSV then
				local pos = Vector2.new(i.Position.X, i.Position.Y) - SVBox.AbsolutePosition
				cpCurS = math.clamp(pos.X / SVBox.AbsoluteSize.X, 0, 1)
				cpCurV = 1 - math.clamp(pos.Y / SVBox.AbsoluteSize.Y, 0, 1)
				UpdateColorRender()
			elseif dragH then
				cpCurH = math.clamp((i.Position.Y - HueBar.AbsolutePosition.Y) / HueBar.AbsoluteSize.Y, 0, 1)
				UpdateColorRender()
			end
		end
	end)

	local btnSkin = Instance.new("TextButton", ColorPickerFrame)
	btnSkin.Size = UDim2.new(0.5, -18, 0, 36)
	btnSkin.Position = UDim2.new(0, 12, 1, -44)
	btnSkin.BackgroundColor3 = C.Purple
	btnSkin.Font = Enum.Font.GothamBold; btnSkin.TextSize = 11
	btnSkin.TextColor3 = C.AccentText; btnSkin.Text = "APPLY SKIN COLOR"
	Instance.new("UICorner", btnSkin).CornerRadius = UDim.new(0, 4)
	btnSkin.MouseButton1Click:Connect(function()
		local c = ColPrev.BackgroundColor3
		local r, g, b = math.floor(c.R*255), math.floor(c.G*255), math.floor(c.B*255)
		sendColor("skin", r, g, b)
		if MS then MS["SkinColor"] = {R=r, G=g, B=b} end
		Notify("Skin Color applied!", true)
	end)
	L.Hover(btnSkin, C.Purple, C.Pink)

	local btnHair = Instance.new("TextButton", ColorPickerFrame)
	btnHair.Size = UDim2.new(0.5, -18, 0, 36)
	btnHair.Position = UDim2.new(0.5, 6, 1, -44)
	btnHair.BackgroundColor3 = C.Purple
	btnHair.Font = Enum.Font.GothamBold; btnHair.TextSize = 11
	btnHair.TextColor3 = C.AccentText; btnHair.Text = "APPLY HAIR COLOR"
	Instance.new("UICorner", btnHair).CornerRadius = UDim.new(0, 4)
	btnHair.MouseButton1Click:Connect(function()
		local c = ColPrev.BackgroundColor3
		local r, g, b = math.floor(c.R*255), math.floor(c.G*255), math.floor(c.B*255)
		sendColor("haircolor", r, g, b)
		if MS then MS["HairColor"] = {R=r, G=g, B=b} end
		Notify("Hair Color applied!", true)
	end)
	L.Hover(btnHair, C.Purple, C.Pink)
end)()

-- Fullbright (Visuals)
L.AddSection(vColR, "Fullbright")
do
	local Lighting = game:GetService("Lighting")
	local FB = {Enabled = false, Brightness = 3, ClockTime = 14, Conn = nil, AddedConn = nil, Saved = nil, Removed = {}, FxState = {}}
	local function fbIsFx(obj)
		return obj:IsA("BlurEffect") or obj:IsA("ColorCorrectionEffect") or obj:IsA("BloomEffect")
			or obj:IsA("SunRaysEffect") or obj:IsA("DepthOfFieldEffect")
	end
	local function fbHandle(obj)
		if obj:IsA("Atmosphere") or obj:IsA("Sky") then
			table.insert(FB.Removed, obj); pcall(function() obj.Parent = nil end)
		elseif fbIsFx(obj) then
			if FB.FxState[obj] == nil then FB.FxState[obj] = obj.Enabled end
			pcall(function() obj.Enabled = false end)
		end
	end
	local function fbApply()
		if Lighting.ClockTime ~= FB.ClockTime then Lighting.ClockTime = FB.ClockTime end
		if Lighting.Brightness ~= FB.Brightness then Lighting.Brightness = FB.Brightness end
		if Lighting.FogEnd ~= 1e6 then Lighting.FogEnd = 1e6 end
		if Lighting.FogStart ~= 0 then Lighting.FogStart = 0 end
		if Lighting.GlobalShadows then Lighting.GlobalShadows = false end
		if Lighting.Ambient ~= Color3.new(1,1,1) then Lighting.Ambient = Color3.new(1,1,1) end
		if Lighting.OutdoorAmbient ~= Color3.new(1,1,1) then Lighting.OutdoorAmbient = Color3.new(1,1,1) end
		if Lighting.ExposureCompensation ~= 0 then Lighting.ExposureCompensation = 0 end
	end
	local function fbDisable()
		FB.Enabled = false
		if FB.Conn then FB.Conn:Disconnect(); FB.Conn = nil end
		if FB.AddedConn then FB.AddedConn:Disconnect(); FB.AddedConn = nil end
		local s = FB.Saved
		if s then
			pcall(function()
				Lighting.ClockTime = s.ClockTime; Lighting.Brightness = s.Brightness; Lighting.FogEnd = s.FogEnd
				Lighting.FogStart = s.FogStart; Lighting.GlobalShadows = s.GlobalShadows
				Lighting.Ambient = s.Ambient; Lighting.OutdoorAmbient = s.OutdoorAmbient
				Lighting.ExposureCompensation = s.ExposureCompensation
			end)
		end
		for _, obj in ipairs(FB.Removed) do pcall(function() obj.Parent = Lighting end) end
		for obj, was in pairs(FB.FxState) do pcall(function() obj.Enabled = was end) end
		FB.Saved = nil; FB.Removed = {}; FB.FxState = {}
	end
	local function fbEnable()
		if FB.Enabled then return end
		FB.Enabled = true
		FB.Saved = {ClockTime=Lighting.ClockTime, Brightness=Lighting.Brightness, FogEnd=Lighting.FogEnd, FogStart=Lighting.FogStart,
			GlobalShadows=Lighting.GlobalShadows, Ambient=Lighting.Ambient, OutdoorAmbient=Lighting.OutdoorAmbient, ExposureCompensation=Lighting.ExposureCompensation}
		for _, obj in ipairs(Lighting:GetChildren()) do fbHandle(obj) end
		FB.AddedConn = Lighting.ChildAdded:Connect(function(obj) if FB.Enabled then fbHandle(obj) end end)
		FB.Conn = R.RenderStepped:Connect(function()
			if SU or not _G.HUB_INJECTED then fbDisable(); return end
			fbApply()
		end)
	end
	L.AddToggle(vColR, "Fullbright", false, function(v) if v then fbEnable() else fbDisable() end end, "BindFullbright")
	L.AddSlider(vColR, "Fullbright Brightness", 1, 10, FB.Brightness, function(v) FB.Brightness = v end)
	L.AddSlider(vColR, "Fullbright Time of Day", 0, 24, FB.ClockTime, function(v) FB.ClockTime = v end)
end
-- ===== FIM PARTE 13 =====

-- ============================================================================
-- ===== PARTE 14/22 =====
-- ABA VISUALS (parte 3): FPS Boost + Visual Spoofer
-- ============================================================================
L.AddSection(vColR, "FPS Boost")
do
	local Lighting = game:GetService("Lighting")
	local active = false
	local potato = MS.FB_Potato == true
	local rangeLevel = math.clamp(tonumber(MS.FB_Range) or 10, 1, 10)
	local conns = {}
	local stdRestore = {}
	local potatoRestore = {}
	local savedLight = {}
	local function safe(fn) local ok, r = pcall(fn); if ok then return r end end
	local function applyQuality(level)
		local q = math.clamp(math.floor(1 + (level - 1) / 9 * 20 + 0.5), 1, 21)
		local name = "Level" .. string.format("%02d", q)
		pcall(function() settings().Rendering.QualityLevel = Enum.QualityLevel[name] end)
	end
	local FX = {ParticleEmitter=true,Trail=true,Beam=true,Fire=true,Smoke=true,Sparkles=true}
	local POST = {BloomEffect=true,BlurEffect=true,SunRaysEffect=true,ColorCorrectionEffect=true,DepthOfFieldEffect=true}
	local function killEffect(obj)
		if FX[obj.ClassName] or POST[obj.ClassName] then
			if obj.Enabled then table.insert(stdRestore,{obj,"Enabled",true}); safe(function() obj.Enabled = false end) end
			if obj:IsA("ParticleEmitter") then table.insert(stdRestore,{obj,"Lifetime",obj.Lifetime}); safe(function() obj.Lifetime = NumberRange.new(0) end)
			elseif obj:IsA("Trail") then table.insert(stdRestore,{obj,"Lifetime",obj.Lifetime}); safe(function() obj.Lifetime = 0 end) end
		end
	end
	local FLAT = Enum.Material.SmoothPlastic
	local function potatoObj(obj)
		if obj:IsA("Decal") or obj:IsA("Texture") then
			if obj.Transparency < 1 then table.insert(potatoRestore,{obj,"Transparency",obj.Transparency}); safe(function() obj.Transparency = 1 end) end
		elseif obj:IsA("BasePart") then
			if obj.Material ~= FLAT then table.insert(potatoRestore,{obj,"Material",obj.Material}); safe(function() obj.Material = FLAT end) end
			if obj.Reflectance > 0 then table.insert(potatoRestore,{obj,"Reflectance",obj.Reflectance}); safe(function() obj.Reflectance = 0 end) end
			if obj.CastShadow then table.insert(potatoRestore,{obj,"CastShadow",true}); safe(function() obj.CastShadow = false end) end
			if obj:IsA("MeshPart") then
				if obj.RenderFidelity ~= Enum.RenderFidelity.Performance then table.insert(potatoRestore,{obj,"RenderFidelity",obj.RenderFidelity}); safe(function() obj.RenderFidelity = Enum.RenderFidelity.Performance end) end
				if obj.TextureID ~= "" then table.insert(potatoRestore,{obj,"TextureID",obj.TextureID}); safe(function() obj.TextureID = "" end) end
			end
		elseif obj:IsA("SurfaceAppearance") then
			for _, p in ipairs({"ColorMap","MetalnessMap","NormalMap","RoughnessMap"}) do
				local ok, cur = pcall(function() return obj[p] end)
				if ok and cur ~= nil and cur ~= "" then table.insert(potatoRestore,{obj,p,cur}); safe(function() obj[p] = "" end) end
			end
		elseif obj:IsA("SpecialMesh") then
			if obj.TextureId ~= "" then table.insert(potatoRestore,{obj,"TextureId",obj.TextureId}); safe(function() obj.TextureId = "" end) end
		end
	end
	local function applyPotatoAll() for _, o in ipairs(game:GetDescendants()) do safe(function() potatoObj(o) end) end end
	local function revertList(list)
		for _, e in ipairs(list) do local o, p, v = e[1], e[2], e[3]; if o and o.Parent then safe(function() o[p] = v end) end end
		table.clear(list)
	end
	local function applyLighting()
		savedLight.GlobalShadows = Lighting.GlobalShadows; savedLight.FogEnd = Lighting.FogEnd; savedLight.FogStart = Lighting.FogStart
		savedLight.EnvD = Lighting.EnvironmentDiffuseScale; savedLight.EnvS = Lighting.EnvironmentSpecularScale
		savedLight.Amb = Lighting.Ambient; savedLight.Out = Lighting.OutdoorAmbient; savedLight.Bri = Lighting.Brightness
		savedLight.Clock = Lighting.ClockTime; savedLight.ColorShift_Top = Lighting.ColorShift_Top; savedLight.ColorShift_Bottom = Lighting.ColorShift_Bottom
		safe(function() savedLight.Quality = settings().Rendering.QualityLevel end)
		applyQuality(rangeLevel)
		safe(function() if setfpscap then setfpscap(0) end end)
		safe(function() Lighting.GlobalShadows = false end)
		safe(function() Lighting.FogEnd = 1e9 end); safe(function() Lighting.FogStart = 1e8 end)
		safe(function() Lighting.EnvironmentDiffuseScale = 0 end); safe(function() Lighting.EnvironmentSpecularScale = 0 end)
		safe(function() Lighting.Ambient = Color3.fromRGB(210,210,210) end); safe(function() Lighting.OutdoorAmbient = Color3.fromRGB(210,210,210) end)
		safe(function() Lighting.Brightness = 2.5 end); safe(function() Lighting.ClockTime = 14 end)
		safe(function() Lighting.ColorShift_Top = Color3.fromRGB(0,0,0) end); safe(function() Lighting.ColorShift_Bottom = Color3.fromRGB(0,0,0) end)
		local atmos = Lighting:FindFirstChildOfClass("Atmosphere")
		if atmos then
			savedLight.atmos = atmos; savedLight.aD = atmos.Density; savedLight.aH = atmos.Haze; savedLight.aG = atmos.Glare
			savedLight.aColor = atmos.Color; savedLight.aDecay = atmos.Decay
			safe(function() atmos.Density = 0 end); safe(function() atmos.Haze = 0 end); safe(function() atmos.Glare = 0 end)
			safe(function() atmos.Color = Color3.fromRGB(255,255,255) end); safe(function() atmos.Decay = Color3.fromRGB(255,255,255) end)
		end
		local terrain = Workspace.Terrain
		if terrain then
			savedLight.terrain = terrain; savedLight.dec = terrain.Decoration
			savedLight.wws = terrain.WaterWaveSize; savedLight.wwp = terrain.WaterWaveSpeed; savedLight.wr = terrain.WaterReflectance
			safe(function() terrain.Decoration = false end); safe(function() terrain.WaterWaveSize = 0 end)
			safe(function() terrain.WaterWaveSpeed = 0 end); safe(function() terrain.WaterReflectance = 0 end)
			local clouds = terrain:FindFirstChildOfClass("Clouds")
			if clouds then savedLight.clouds = clouds; savedLight.ce = clouds.Enabled; safe(function() clouds.Enabled = false end) end
		end
	end
	local function restoreLighting()
		if savedLight.Quality ~= nil then safe(function() settings().Rendering.QualityLevel = savedLight.Quality end)
		else safe(function() settings().Rendering.QualityLevel = Enum.QualityLevel.Automatic end) end
		local s = savedLight
		if s.GlobalShadows ~= nil then safe(function() Lighting.GlobalShadows = s.GlobalShadows end) end
		if s.FogEnd ~= nil then safe(function() Lighting.FogEnd = s.FogEnd end) end
		if s.FogStart ~= nil then safe(function() Lighting.FogStart = s.FogStart end) end
		if s.EnvD ~= nil then safe(function() Lighting.EnvironmentDiffuseScale = s.EnvD end) end
		if s.EnvS ~= nil then safe(function() Lighting.EnvironmentSpecularScale = s.EnvS end) end
		if s.Amb ~= nil then safe(function() Lighting.Ambient = s.Amb end) end
		if s.Out ~= nil then safe(function() Lighting.OutdoorAmbient = s.Out end) end
		if s.Bri ~= nil then safe(function() Lighting.Brightness = s.Bri end) end
		if s.Clock ~= nil then safe(function() Lighting.ClockTime = s.Clock end) end
		if s.ColorShift_Top ~= nil then safe(function() Lighting.ColorShift_Top = s.ColorShift_Top end) end
		if s.ColorShift_Bottom ~= nil then safe(function() Lighting.ColorShift_Bottom = s.ColorShift_Bottom end) end
		if s.atmos then
			safe(function() s.atmos.Density = s.aD end); safe(function() s.atmos.Haze = s.aH end); safe(function() s.atmos.Glare = s.aG end)
			if s.aColor then safe(function() s.atmos.Color = s.aColor end) end
			if s.aDecay then safe(function() s.atmos.Decay = s.aDecay end) end
		end
		if s.terrain then
			safe(function() s.terrain.Decoration = s.dec end); safe(function() s.terrain.WaterWaveSize = s.wws end)
			safe(function() s.terrain.WaterWaveSpeed = s.wwp end); safe(function() s.terrain.WaterReflectance = s.wr end)
		end
		if s.clouds then safe(function() s.clouds.Enabled = s.ce end) end
		savedLight = {}
	end
	local function enable()
		if active then return end
		active = true; applyLighting()
		for _, o in ipairs(game:GetDescendants()) do safe(function() killEffect(o) end) end
		if potato then applyPotatoAll() end
		table.insert(conns, Workspace.DescendantAdded:Connect(function(o) if not active then return end; safe(function() killEffect(o) end); if potato then safe(function() potatoObj(o) end) end end))
		table.insert(conns, Lighting.DescendantAdded:Connect(function(o) if active then safe(function() killEffect(o) end) end end))
	end
	local function disable()
		if not active then return end
		active = false
		for _, c in ipairs(conns) do safe(function() c:Disconnect() end) end
		table.clear(conns); revertList(potatoRestore); revertList(stdRestore); restoreLighting()
	end
	task.spawn(function() repeat task.wait(0.5) until SU; disable() end)
	L.AddToggle(vColR, "Enable FPS Boost", false, function(v) if v then enable() else disable() end end, "BindFpsBoost")
	L.AddSlider(vColR, "Render Range (1 = near, 10 = far)", 1, 10, rangeLevel, function(v)
		rangeLevel = math.clamp(math.floor(v), 1, 10); MS.FB_Range = rangeLevel
		if active then applyQuality(rangeLevel) end
		if _G.SaveSettings then _G.SaveSettings() end
	end)
	L.AddToggle(vColR, "Potato Mode (flat materials, no textures)", potato, function(v)
		potato = v and true or false; MS.FB_Potato = potato
		if active then if potato then applyPotatoAll() else revertList(potatoRestore) end end
		if _G.SaveSettings then _G.SaveSettings() end
	end, nil)
end

-- Visual Spoofer (Visuals)
L.AddSection(vColR, "Target & Visual Spoofer")
do
	local spoofActive = false
	local spoofCfg = {targetName="", targetDisplay="", newDisplay="", newUser="", avatarId=nil, pro="", rep="", rank="", lastAppliedDisplay=nil, lastAppliedUser=nil}
	local function patchOverheadLabel(infoLabel)
		if not infoLabel or not infoLabel:IsA("TextLabel") or spoofCfg.targetName == "" then return end
		local currentText = infoLabel.Text
		local matchFound = string.find(currentText, spoofCfg.targetName)
			or (spoofCfg.targetDisplay ~= "" and string.find(currentText, spoofCfg.targetDisplay))
			or (spoofCfg.lastAppliedDisplay and string.find(currentText, spoofCfg.lastAppliedDisplay))
		if matchFound then
			local escTarget = spoofCfg.targetName:gsub("([^%w])", "%%%1")
			local updated = currentText:gsub(escTarget, spoofCfg.newDisplay ~= "" and spoofCfg.newDisplay or spoofCfg.targetName)
			if spoofCfg.targetDisplay ~= "" then updated = updated:gsub(spoofCfg.targetDisplay:gsub("([^%w])", "%%%1"), spoofCfg.newDisplay) end
			if spoofCfg.lastAppliedDisplay then updated = updated:gsub(spoofCfg.lastAppliedDisplay:gsub("([^%w])", "%%%1"), spoofCfg.newDisplay) end
			if infoLabel.Text ~= updated then infoLabel.Text = updated end
		end
	end
	local _spAcc = 0
	R.RenderStepped:Connect(function(dt)
		if SU or not spoofActive or spoofCfg.targetName == "" then return end
		_spAcc += dt; if _spAcc < 0.05 then return end; _spAcc = 0
		local targetChar = workspace:FindFirstChild(spoofCfg.targetName)
		if targetChar and targetChar:FindFirstChild("Head") then
			local head = targetChar.Head
			local r1 = head:FindFirstChild("rpglvl")
			if r1 and r1:FindFirstChild("fram") and r1.fram:FindFirstChild("name") and r1.fram.name:FindFirstChild("info") then patchOverheadLabel(r1.fram.name.info) end
			local r2 = head:FindFirstChild("Info")
			if r2 and r2:FindFirstChild("fram") and r2.fram:FindFirstChild("name") and r2.fram.name:FindFirstChild("info") then patchOverheadLabel(r2.fram.name.info) end
		end
		local pg = LP:FindFirstChild("PlayerGui")
		if pg and pg:FindFirstChild("Main") then
			local q = pg.Main:FindFirstChild("ingame")
			if q and q:FindFirstChild("Missionstory") and q.Missionstory:FindFirstChild("bg") and q.Missionstory.bg:FindFirstChild("name") then
				local qLabel = q.Missionstory.bg.name
				if qLabel:IsA("TextLabel") then
					local cur = qLabel.Text
					if string.find(cur, spoofCfg.targetName) then
						local cleanUser = spoofCfg.newUser:gsub("^@", "")
						qLabel.Text = cur:gsub(spoofCfg.targetName:gsub("([^%w])", "%%%1"), cleanUser)
					end
				end
			end
		end
	end)
	task.spawn(function()
		while not SU do
			task.wait(0.4)
			if spoofActive and spoofCfg.targetName ~= "" then
				local pObj = P:FindFirstChild(spoofCfg.targetName)
				if pObj then
					for _, val in ipairs(pObj:GetDescendants()) do
						if val:IsA("StringValue") or val:IsA("IntValue") or val:IsA("NumberValue") then
							local n = val.Name:lower()
							if n:find("pro") and spoofCfg.pro ~= "" then val.Value = val:IsA("IntValue") and (tonumber(spoofCfg.pro) or 0) or spoofCfg.pro
							elseif (n:find("rep") or n:find("bounty")) and spoofCfg.rep ~= "" then val.Value = val:IsA("IntValue") and (tonumber(spoofCfg.rep) or 0) or spoofCfg.rep
							elseif n:find("rank") and spoofCfg.rank ~= "" then val.Value = val:IsA("IntValue") and (tonumber(spoofCfg.rank) or 0) or spoofCfg.rank end
						end
					end
				end
			end
		end
	end)
	L.AddTextBox(vColR, "Target Username", "Real Username...", function(v)
		spoofCfg.targetName = v
		local p = P:FindFirstChild(v); spoofCfg.targetDisplay = p and p.DisplayName or ""
	end)
	L.AddTextBox(vColR, "Fake Display Name", "Overhead / Quest Display...", function(v) spoofCfg.newDisplay = v end)
	L.AddTextBox(vColR, "Fake Username (@)", "@NewUser...", function(v) if v ~= "" and not v:find("^@") then v = "@" .. v end; spoofCfg.newUser = v end)
	L.AddTextBox(vColR, "Fake Avatar / User ID", "Numeric User ID...", function(v) spoofCfg.avatarId = tonumber(v) end)
	L.AddTextBox(vColR, "Fake Pro Value", "Ex: 1000", function(v) spoofCfg.pro = v end)
	L.AddTextBox(vColR, "Fake Rep/Bounty Value", "Ex: 5000000", function(v) spoofCfg.rep = v end)
	L.AddTextBox(vColR, "Fake Rank Value", "Ex: S3", function(v) spoofCfg.rank = v end)
	L.AddToggle(vColR, "Enable Visual Spoofing", false, function(v)
		spoofActive = v
		if v then Notify("Visual Spoofer Active on " .. (spoofCfg.targetName ~= "" and spoofCfg.targetName or "Target"), true)
		else Notify("Visual Spoofer disabled.", true) end
	end, nil)
end
-- ===== FIM PARTE 14 =====

-- ============================================================================
-- ===== PARTE 15/22 =====
-- ABA MISC (parte 1): Bounty + Unbreakable + No Danger + Squad + Puppet Race + Race Changer + Move Speed
-- ============================================================================
local xColL, xColR = L.CreateColumns(pMisc)

-- Bounty Detector + BountyGui
local BOUNTY_DETECTOR_ENABLED, currentHunter = false, nil
L.AddSection(xColL, "Bounty & Combat Flags")
L.AddToggle(xColL, "Bounty Hunter Detector", false, function(v) BOUNTY_DETECTOR_ENABLED = v end, "BountyKey")

;(function()
	local BountyGui = Instance.new("ScreenGui")
	BountyGui.Name = "VoidBounty_Gui"; BountyGui.IgnoreGuiInset = true
	BountyGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	BountyGui.Parent = hui or LP:FindFirstChildOfClass("PlayerGui")

	local bountyFrame = Instance.new("Frame", BountyGui)
	bountyFrame.AnchorPoint = Vector2.new(0.5, 0); bountyFrame.Position = UDim2.new(0.5, 0, 0, 12)
	bountyFrame.Size = UDim2.new(0, 340, 0, 70); bountyFrame.BackgroundColor3 = Color3.fromRGB(10,10,14)
	bountyFrame.BackgroundTransparency = 0.15; bountyFrame.Visible = false; bountyFrame.ClipsDescendants = true
	Instance.new("UICorner", bountyFrame).CornerRadius = UDim.new(0, 12)
	local bfStroke = Instance.new("UIStroke", bountyFrame)
	bfStroke.Color = Color3.fromRGB(255,40,40); bfStroke.Thickness = 1.8; bfStroke.Transparency = 0.3
	local topLine = Instance.new("Frame", bountyFrame)
	topLine.Size = UDim2.new(1,0,0,3); topLine.Position = UDim2.new(0,0,0,0)
	topLine.BackgroundColor3 = Color3.fromRGB(255,30,30); topLine.BorderSizePixel = 0
	local bIcon = Instance.new("ImageLabel", bountyFrame)
	bIcon.Size = UDim2.new(0,50,0,50); bIcon.Position = UDim2.new(0,10,0.5,-23)
	bIcon.BackgroundColor3 = Color3.fromRGB(0,0,0); bIcon.BackgroundTransparency = 0.5
	Instance.new("UICorner", bIcon).CornerRadius = UDim.new(1,0)
	local bIconStroke = Instance.new("UIStroke", bIcon)
	bIconStroke.Color = Color3.fromRGB(255,40,40); bIconStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	local bTitle = Instance.new("TextLabel", bountyFrame)
	bTitle.Size = UDim2.new(1,-70,0,20); bTitle.Position = UDim2.new(0,70,0,10); bTitle.BackgroundTransparency = 1
	bTitle.Font = Enum.Font.GothamBold; bTitle.TextSize = 13; bTitle.TextColor3 = Color3.fromRGB(255,80,80)
	bTitle.Text = "Você está sendo caçado!"; bTitle.TextXAlignment = Enum.TextXAlignment.Left
	local bNameTxt = Instance.new("TextLabel", bountyFrame)
	bNameTxt.Size = UDim2.new(1,-70,0,16); bNameTxt.Position = UDim2.new(0,70,0,32); bNameTxt.BackgroundTransparency = 1
	bNameTxt.Font = Enum.Font.Gotham; bNameTxt.TextSize = 13; bNameTxt.TextColor3 = Color3.fromRGB(255,255,255)
	bNameTxt.Text = "Caçador: [Desconhecido]"; bNameTxt.TextXAlignment = Enum.TextXAlignment.Left

	task.spawn(function()
		if not _G.HUB_INJECTED then repeat task.wait(1) until _G.HUB_INJECTED or SU end
		if SU then return end
		while task.wait(1.5) do
			if SU then if BountyGui then pcall(function() BountyGui:Destroy() end) end; break end
			if not BOUNTY_DETECTOR_ENABLED or _G.VoidBounty_HiddenByTP then bountyFrame.Visible = false; continue end
			local found = nil
			pcall(function()
				local mt = workspace:FindFirstChild("missiontypes")
				if mt then
					local current = mt:FindFirstChild("currentmissions")
					if current then
						for _, missionFolder in ipairs(current:GetChildren()) do
							local mText = missionFolder:FindFirstChild("text"); local mTeam = missionFolder:FindFirstChild("team")
							if mText and mTeam and mText:IsA("StringValue") and mTeam:IsA("StringValue") then
								if mText.Value:match("Locate and execute " .. LP.Name) then
									local hunterName = mTeam.Value
									if hunterName and hunterName ~= "" then
										local hPlayer = P:FindFirstChild(hunterName)
										if hPlayer then found = hPlayer; break end
									end
								end
							end
						end
					end
				end
			end)
			currentHunter = found
			if currentHunter then
				bountyFrame.Visible = true; bNameTxt.Text = currentHunter.Name
				bIcon.Image = "rbxthumb://type=AvatarHeadShot&id="..currentHunter.UserId.."&w=150&h=150"
			else bountyFrame.Visible = false end
		end
	end)
end)()

local UNBREAK_BLOCK_ENABLED = false
L.AddToggle(xColL, "Unbreakable Block", false, function(v)
	UNBREAK_BLOCK_ENABLED = v
	if not v then
		local char = LP.Character
		if char and char:FindFirstChild("gunfolder") and char.gunfolder:FindFirstChild("blockbreaker") then
			char.gunfolder.blockbreaker.Parent = char
		end
	end
end, nil)

local ANTI_COMBAT_ENABLED = false
L.AddToggle(xColL, "No Danger", false, function(v) ANTI_COMBAT_ENABLED = v end, nil)
L.AddKeybindRowOnly(xColL, "Force Reset Character", "BindForceReset", function()
	local char = LP.Character
	if char then
		local hum = char:FindFirstChild("Humanoid")
		if hum then hum.Health = 0 else char:BreakJoints() end
	end
end)

task.spawn(function()
	if not _G.HUB_INJECTED then repeat task.wait(1) until _G.HUB_INJECTED or SU end
	if SU then return end
	while task.wait(0.2) do
		if SU then break end
		if UNBREAK_BLOCK_ENABLED then
			local char = LP.Character
			if char and char:FindFirstChild("gunfolder") and char.gunfolder:FindFirstChild("blockbreaker") then
				char.gunfolder.blockbreaker.Parent = game.Lighting
			end
		end
		if ANTI_COMBAT_ENABLED then
			if LP:FindFirstChild("incombat") then LP.incombat.Value = false end
			if LP.Character and LP.Character:FindFirstChild("incombat") then LP.Character.incombat.Value = false end
		end
	end
end)

-- Squad Engine & Directory
L.AddSection(xColR, "Squad Engine & Directory")
do
	local trackerFrame = nil
	local function openPartyTrackerUI()
		if trackerFrame and trackerFrame.Parent then trackerFrame.Visible = not trackerFrame.Visible; return end
		trackerFrame = Instance.new("Frame"); trackerFrame.Name = "PartyTrackerFrame"
		trackerFrame.Size = UDim2.new(0,520,0,360); trackerFrame.Position = UDim2.new(0.5,-260,0.5,-180)
		trackerFrame.BackgroundColor3 = C.Bg; trackerFrame.BorderSizePixel = 0
		trackerFrame.Active = true; trackerFrame.Draggable = true; trackerFrame.Parent = SG
		Instance.new("UICorner", trackerFrame).CornerRadius = UDim.new(0, 8)
		local sStroke = Instance.new("UIStroke", trackerFrame); sStroke.Color = C.Stroke; sStroke.Thickness = 1.5
		local head = Instance.new("Frame", trackerFrame)
		head.Size = UDim2.new(1,0,0,34); head.BackgroundColor3 = C.Panel; head.BorderSizePixel = 0
		Instance.new("UICorner", head).CornerRadius = UDim.new(0, 8)
		local title = Instance.new("TextLabel", head)
		title.Size = UDim2.new(1,-40,1,0); title.Position = UDim2.new(0,12,0,0); title.BackgroundTransparency = 1
		title.Font = Enum.Font.GothamBold; title.TextSize = 12; title.TextColor3 = C.Text
		title.Text = "SQUAD PARAMETER ENGINE & DIRECTORY"; title.TextXAlignment = Enum.TextXAlignment.Left
		local closeBtn = Instance.new("TextButton", head)
		closeBtn.Size = UDim2.new(0,24,0,24); closeBtn.Position = UDim2.new(1,-30,0.5,-12); closeBtn.BackgroundTransparency = 1
		closeBtn.Font = Enum.Font.GothamBold; closeBtn.TextSize = 12; closeBtn.TextColor3 = C.Muted; closeBtn.Text = "✕"
		closeBtn.MouseButton1Click:Connect(function() trackerFrame.Visible = false end)

		local editor = Instance.new("Frame", trackerFrame)
		editor.Size = UDim2.new(0,330,1,-44); editor.Position = UDim2.new(0,8,0,38); editor.BackgroundTransparency = 1
		local sBox = Instance.new("TextBox", editor)
		sBox.Size = UDim2.new(1,0,0,30); sBox.BackgroundColor3 = C.Card; sBox.TextColor3 = C.Pink
		sBox.PlaceholderText = "Search target party username..."; sBox.Font = Enum.Font.GothamBold; sBox.TextSize = 11; sBox.BorderSizePixel = 0
		Instance.new("UICorner", sBox).CornerRadius = UDim.new(0, 4)
		local eScroll = Instance.new("ScrollingFrame", editor)
		eScroll.Size = UDim2.new(1,0,1,-36); eScroll.Position = UDim2.new(0,0,0,34)
		eScroll.BackgroundTransparency = 1; eScroll.BorderSizePixel = 0; eScroll.ScrollBarThickness = 2
		local eLayout = Instance.new("UIListLayout", eScroll); eLayout.Padding = UDim.new(0,4)

		local sidebar = Instance.new("Frame", trackerFrame)
		sidebar.Size = UDim2.new(1,-354,1,-44); sidebar.Position = UDim2.new(0,346,0,38)
		sidebar.BackgroundColor3 = C.Card; sidebar.BackgroundTransparency = 0.3
		Instance.new("UICorner", sidebar).CornerRadius = UDim.new(0, 6)
		local sbTitle = Instance.new("TextLabel", sidebar)
		sbTitle.Size = UDim2.new(1,-10,0,24); sbTitle.Position = UDim2.new(0,8,0,2); sbTitle.BackgroundTransparency = 1
		sbTitle.Font = Enum.Font.GothamBold; sbTitle.TextSize = 10; sbTitle.TextColor3 = C.Muted
		sbTitle.Text = "ACTIVE SQUADS"; sbTitle.TextXAlignment = Enum.TextXAlignment.Left
		local sbScroll = Instance.new("ScrollingFrame", sidebar)
		sbScroll.Size = UDim2.new(1,-6,1,-30); sbScroll.Position = UDim2.new(0,3,0,26)
		sbScroll.BackgroundTransparency = 1; sbScroll.BorderSizePixel = 0; sbScroll.ScrollBarThickness = 2
		local sbLayout = Instance.new("UIListLayout", sbScroll); sbLayout.Padding = UDim.new(0,3)

		local function refreshDirectory()
			for _, c in ipairs(sbScroll:GetChildren()) do if c:IsA("TextButton") then c:Destroy() end end
			local vc = workspace:FindFirstChild("VC"); local cp = vc and vc:FindFirstChild("currentparties")
			if not cp then return end
			local folders = cp:GetChildren(); sbScroll.CanvasSize = UDim2.new(0,0,0,#folders*24)
			for _, f in ipairs(folders) do
				local b = Instance.new("TextButton", sbScroll)
				b.Size = UDim2.new(1,-4,0,20); b.BackgroundColor3 = C.Bg
				b.Text = "📁 " .. f.Name; b.TextColor3 = (sBox.Text == f.Name) and C.Pink or C.Text
				b.Font = Enum.Font.GothamMedium; b.TextSize = 10; b.TextXAlignment = Enum.TextXAlignment.Left
				Instance.new("UICorner", b).CornerRadius = UDim.new(0, 3)
				b.MouseButton1Click:Connect(function() sBox.Text = f.Name end)
			end
		end
		local function refreshEditor(target)
			for _, c in ipairs(eScroll:GetChildren()) do if c:IsA("Frame") then c:Destroy() end end
			if target == "" then return end
			local vc = workspace:FindFirstChild("VC"); local cp = vc and vc:FindFirstChild("currentparties")
			local folder = cp and cp:FindFirstChild(target); if not folder then return end
			local items = folder:GetChildren(); eScroll.CanvasSize = UDim2.new(0,0,0,#items*38)
			for _, obj in ipairs(items) do
				if obj:IsA("ValueBase") then
					local row = Instance.new("Frame", eScroll)
					row.Size = UDim2.new(1,-4,0,34); row.BackgroundColor3 = C.Card
					Instance.new("UICorner", row).CornerRadius = UDim.new(0, 4)
					local lbl = Instance.new("TextLabel", row)
					lbl.Size = UDim2.new(0.4,0,1,0); lbl.Position = UDim2.new(0,8,0,0); lbl.BackgroundTransparency = 1
					lbl.Text = obj.Name:upper(); lbl.Font = Enum.Font.GothamBold; lbl.TextSize = 10; lbl.TextColor3 = C.Muted
					lbl.TextXAlignment = Enum.TextXAlignment.Left
					local tb = Instance.new("TextBox", row)
					tb.Size = UDim2.new(0.55,0,0,24); tb.Position = UDim2.new(0.42,0,0.5,-12)
					tb.BackgroundColor3 = C.Bg; tb.TextColor3 = C.Text; tb.Font = Enum.Font.Gotham; tb.TextSize = 11
					Instance.new("UICorner", tb).CornerRadius = UDim.new(0, 4)
					local curVal = obj:IsA("ObjectValue") and (obj.Value and obj.Value.Name or "none") or tostring(obj.Value)
					tb.Text = curVal
					tb.FocusLost:Connect(function()
						pcall(function()
							if obj:IsA("ObjectValue") then
								local p = P:FindFirstChild(tb.Text)
								obj.Value = p or (workspace:FindFirstChild(tb.Text) or folder)
							elseif obj:IsA("IntValue") or obj:IsA("NumberValue") then obj.Value = tonumber(tb.Text) or 0
							elseif obj:IsA("BoolValue") then obj.Value = (tb.Text:lower() == "true")
							else obj.Value = tb.Text end
						end)
					end)
				end
			end
		end
		sBox:GetPropertyChangedSignal("Text"):Connect(function() refreshEditor(sBox.Text) end)
		refreshDirectory()
		task.spawn(function()
			while trackerFrame and trackerFrame.Parent and not SU do
				task.wait(1); if trackerFrame.Visible then refreshDirectory() end
			end
		end)
	end
	L.AddButton(xColR, "Open Squad Parameter Window", openPartyTrackerUI)
end
-- ===== FIM PARTE 15 =====-- ============================================================================
-- ===== PARTE 16/22 =====
-- ABA MISC (parte 2): Puppet Race + Race Changer + Move Speed Augment + Rank + Reset + Outfit + Age
-- ============================================================================
-- Puppet Race (Jumps)
do
	local function activatePuppetJump()
		local statz = LP:FindFirstChild("statz")
		if statz then
			local race = statz:FindFirstChild("race")
			if race and race:IsA("StringValue") then
				if race.Value ~= "puppet" then _G.OriginalRace = race.Value end
				race.Value = "puppet"
				Notify("Puppet Jump activated! Local race set to 'puppet'.", true)
			else Notify("ERROR: 'race' value not found in statz.", true) end
		else Notify("ERROR: 'statz' folder not found.", true) end
	end
	local function restorePuppetJump()
		if not _G.OriginalRace then Notify("Puppet Jump has not been activated yet!", true); return end
		local statz = LP:FindFirstChild("statz")
		if statz then
			local race = statz:FindFirstChild("race")
			if race and race:IsA("StringValue") then
				race.Value = _G.OriginalRace
				Notify("Race restored to: " .. _G.OriginalRace, true)
			end
		end
	end
	L.AddSection(xColL, "Puppet Race (Jumps)")
	L.AddKeybindRowOnly(xColL, "Bind: Puppet Jump (Activate)", "BindPuppetJump", activatePuppetJump)
	L.AddButton(xColL, "Puppet Jump (Activate)", activatePuppetJump)
	L.AddButton(xColL, "Reset Race Jump (Restore)", restorePuppetJump)
end

-- Race Changer
L.AddSection(xColL, "Race Changer")
local _statzTargetName = "Race"
local _statzNewValue = ""
L.AddTextBox(xColL, "Race Changer", "Race", function(v) _statzTargetName = v end)
L.AddTextBox(xColL, "New Race", "Type value here...", function(v) _statzNewValue = v end)
L.AddButton(xColL, "Apply Race", function()
	if _statzTargetName == "" then Notify("Digite o nome do StringValue primeiro!", true); return end
	local ok, err = pcall(function()
		local statzFolder = LP:FindFirstChild("paste statz") or LP:FindFirstChild("statz")
		if not statzFolder then error("'paste statz' ou 'statz' nao encontrado em LocalPlayer!") end
		local sv = statzFolder:FindFirstChild(_statzTargetName)
		if not sv then
			for _, desc in ipairs(statzFolder:GetDescendants()) do
				if desc.Name == _statzTargetName and desc:IsA("StringValue") then sv = desc; break end
			end
		end
		if not sv then error("StringValue '" .. _statzTargetName .. "' nao encontrado em " .. statzFolder.Name .. "!") end
		if not sv:IsA("StringValue") then error("'" .. _statzTargetName .. "' e um " .. sv.ClassName .. ", nao StringValue!") end
		sv.Value = _statzNewValue
	end)
	if ok then Notify("[OK] Race = " .. _statzNewValue, true) else Notify("[ERRO] " .. tostring(err), true) end
end)

-- Move Speed Augment
L.AddSection(xColL, "Move Speed Augment")
do
	local _msTargetSpeed = 300
	local _msActive = false
	local _msController = {Connections = {}, ActiveTest = nil, Stopped = false}
	local function _msConnect(signal, cb, list) local c = signal:Connect(cb); table.insert(list or _msController.Connections, c); return c end
	local function _msDisconnectAll(list) for _, c in ipairs(list) do pcall(function() c:Disconnect() end) end; table.clear(list) end
	local function _msFindValue(container, name) if not container then return nil end; local obj = container:FindFirstChild(name); if obj and obj:IsA("ValueBase") then return obj end; return nil end
	local function _msReadValue(container, name) local obj = _msFindValue(container, name); if obj then return obj.Value end; local attr = container:GetAttribute(name); if attr ~= nil then return attr end; return nil end
	local function _msWriteValue(container, name, value)
		local obj = _msFindValue(container, name)
		if obj then local ok = pcall(function() obj.Value = value end); return ok end
		if container:GetAttribute(name) ~= nil then local ok = pcall(function() container:SetAttribute(name, value) end); return ok end
		return false
	end
	local function _msBeginWatch(character, flyjutsu)
		if not _msActive or _msController.Stopped then return end
		local root = character:FindFirstChild("HumanoidRootPart"); if not root then return end
		local test = {Connections = {}, Finished = false, OriginalSpeed = _msReadValue(flyjutsu, "speed"), OriginalOrigSpeed = _msReadValue(flyjutsu, "origspeed")}
		_msController.ActiveTest = test
		_msWriteValue(flyjutsu, "speed", _msTargetSpeed); _msWriteValue(flyjutsu, "origspeed", _msTargetSpeed)
		task.spawn(function()
			while _msActive and not test.Finished and flyjutsu.Parent do
				if _msReadValue(flyjutsu, "speed") ~= _msTargetSpeed then _msWriteValue(flyjutsu, "speed", _msTargetSpeed) end
				if _msReadValue(flyjutsu, "origspeed") ~= _msTargetSpeed then _msWriteValue(flyjutsu, "origspeed", _msTargetSpeed) end
				task.wait(0.03)
			end
		end)
		local function finish()
			if test.Finished then return end
			test.Finished = true; _msDisconnectAll(test.Connections)
			if test.OriginalSpeed ~= nil then _msWriteValue(flyjutsu, "speed", test.OriginalSpeed) end
			if test.OriginalOrigSpeed ~= nil then _msWriteValue(flyjutsu, "origspeed", test.OriginalOrigSpeed) end
			_msController.ActiveTest = nil
		end
		_msConnect(character.ChildRemoved, function(child) if child == flyjutsu then finish() end end, test.Connections)
		task.spawn(function() while not test.Finished and flyjutsu.Parent do task.wait(0.1) end; if not test.Finished then finish() end end)
	end
	local function _msWatchCharacter(character)
		_msConnect(character.ChildAdded, function(child) if child.Name == "flyjutsu" then _msBeginWatch(character, child) end end)
		local existing = character:FindFirstChild("flyjutsu"); if existing then task.defer(_msBeginWatch, character, existing) end
	end
	local function _msStop()
		_msActive = false
		local test = _msController.ActiveTest
		if test then test.Finished = true; _msDisconnectAll(test.Connections) end
		_msDisconnectAll(_msController.Connections)
		_msController.ActiveTest = nil; _msController.Connections = {}
	end
	local function _msStart()
		_msStop(); _msActive = true; _msController.Connections = {}
		if LP.Character then _msWatchCharacter(LP.Character) end
		_msConnect(LP.CharacterAdded, function(char) task.wait(1); if _msActive then _msWatchCharacter(char) end end)
		Notify("[SPEED] Ativo! Speed alvo: " .. _msTargetSpeed, true)
	end
	L.AddTextBox(xColL, "Target Speed (min 300)", "Ex: 500", function(v) local num = tonumber(v); if num then _msTargetSpeed = math.max(300, math.floor(num)); Notify("[SPEED] Velocidade: " .. _msTargetSpeed, true) end end)
	L.AddToggle(xColL, "Enable Move Speed Augment", false, function(v) if v then _msStart() else _msStop(); Notify("[SPEED] Desativado.", true) end; MS.MoveSpeedAugment = v end, nil)
end

-- Infinite Rank Up + Reset Data
L.AddSection(xColR, "Infinite Rank Up")
do
	local _ranksToGain = 10
	local _rankBusy = false
	L.AddTextBox(xColR, "Ranks to Gain (MAX-#)", "10", function(v) local n = tonumber(v); if n and n >= 1 then _ranksToGain = math.floor(n) end end)
	L.AddButton(xColR, "Infinite Rank Up", function()
		if _rankBusy then Notify("[Rank] Already running!", true); return end
		local se = LP:FindFirstChild("startevent"); if not se then Notify("[Rank] startevent not found in LocalPlayer!", true); return end
		_rankBusy = true
		task.spawn(function()
			for i = 1, _ranksToGain do
				if SU then break end
				pcall(function() se:FireServer("maxlvlpres2") end)
				task.wait()
			end
			_rankBusy = false; Notify("[Rank] Done! Fired " .. _ranksToGain .. "x", true)
		end)
	end)

	local _resetBtn, _resetArmed = nil, false
	_resetBtn = L.AddButton(xColR, "Reset Data (Reset Spins NOW)", function()
		if not _resetArmed then
			_resetArmed = true; _resetBtn.Text = "Click again to CONFIRM (3s)"; _resetBtn.TextColor3 = C.Pink
			task.delay(3, function()
				if _resetArmed then _resetArmed = false; _resetBtn.Text = "Reset Data (Reset Spins NOW)"; _resetBtn.TextColor3 = C.Text end
			end)
			return
		end
		_resetArmed = false; _resetBtn.Text = "Reset Data (Reset Spins NOW)"; _resetBtn.TextColor3 = C.Text
		local se = LP:FindFirstChild("startevent"); if not se then Notify("[Reset] startevent not found!", true); return end
		pcall(function() se:FireServer("band", "\128") end)
		task.wait()
		game:GetService("TeleportService"):Teleport(game.PlaceId, LP)
	end)
end

-- Outfit Loader
L.AddSection(xColR, "Outfit Loader")
local _selectedOutfitSlot = 1
local _outfitSlotOptions = {"1","2","3","4","5","6","7","8","9","10"}
L.AddDropdownList(xColR, "Select Outfit Slot (1-10)", _outfitSlotOptions, "1", function(val) _selectedOutfitSlot = tonumber(val) or 1 end)
L.AddButton(xColR, "Load Outfit", function()
	pcall(function()
		local se = LP:FindFirstChild("startevent")
			or (LP.Character and LP.Character:FindFirstChild("startevent"))
			or game:GetService("ReplicatedStorage"):FindFirstChild("startevent")
		if se then se:FireServer("loadoutfit", _selectedOutfitSlot); Notify("[Outfit] Slot " .. _selectedOutfitSlot .. " loaded!", true)
		else Notify("ERROR: startevent not found in LocalPlayer!", true) end
	end)
end)

-- Age Changer
L.AddSection(xColR, "Age Changer (Size)")
local AgeSize = {}
AgeSize.CurrentAge = 15
function AgeSize.ApplySizeByAge(age)
	age = math.max(9, math.min(30, math.floor(age))); AgeSize.CurrentAge = age
	local scale = 0.6 + (age - 9) * 0.03
	local character = LP.Character; if not character or not character.Parent then return age end
	local humanoid = character:FindFirstChildOfClass("Humanoid"); if not humanoid then return age end
	if not character:FindFirstChild("TamanoOriginalGuardado") then
		local marca = Instance.new("BoolValue"); marca.Name = "TamanoOriginalGuardado"; marca.Parent = character
	end
	for _, part in pairs(character:GetChildren()) do
		if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then
			if not part:FindFirstChild("TamanoOriginal") then
				local to = Instance.new("Vector3Value"); to.Name = "TamanoOriginal"; to.Value = part.Size; to.Parent = part
			end
			local to = part:FindFirstChild("TamanoOriginal")
			if to then part.Size = to.Value * Vector3.new(scale, scale, scale) end
		end
	end
	if humanoid then
		if not humanoid:FindFirstChild("AlturaOriginal") then
			local ao = Instance.new("NumberValue"); ao.Name = "AlturaOriginal"; ao.Value = humanoid.HipHeight; ao.Parent = humanoid
		end
		local ao = humanoid:FindFirstChild("AlturaOriginal")
		if ao then humanoid.HipHeight = ao.Value * scale end
	end
	return age
end
L.AddTextBox(xColR, "Change Age (9-30)", "Ex: 15", function(v)
	local num = tonumber(v)
	if num then local applied = AgeSize.ApplySizeByAge(num); Notify("[Age] Changed to " .. applied .. " years old!", true) end
end)
L.AddButton(xColR, "Reset Age to Normal (15)", function() AgeSize.ApplySizeByAge(15); Notify("[Age] Reset to normal age (15).", true) end)
LP.CharacterAdded:Connect(function(char)
	task.wait(1)
	if AgeSize.CurrentAge and AgeSize.CurrentAge ~= 15 then AgeSize.ApplySizeByAge(AgeSize.CurrentAge) end
end)
-- ===== FIM PARTE 16 =====

-- ============================================================================
-- ===== PARTE 17/22 =====
-- ABA MISC (parte 3): Anti-Spawn Kill + Spectate + Kunai TP + MyCode Viewer
-- ============================================================================
L.AddSection(xColR, "Anti-Spawn Kill")
local ASK_HEIGHT = 5000000
local _ask_charConn = nil
local function _ask_doTP(char)
	local c = char or LP.Character; if not c then return end
	local root = c:FindFirstChild("HumanoidRootPart")
		or (pcall(function() root = c:WaitForChild("HumanoidRootPart", 6) end) and root)
	if not root then return end
	pcall(function()
		root.CFrame = CFrame.new(root.Position.X, ASK_HEIGHT, root.Position.Z)
		local pName = "AskSafePlatform"
		if not workspace:FindFirstChild(pName) then
			local part = Instance.new("Part")
			part.Name = pName; part.Anchored = true; part.Size = Vector3.new(100, 5, 100)
			part.Position = Vector3.new(root.Position.X, ASK_HEIGHT - 4, root.Position.Z)
			part.Transparency = 1; part.Parent = workspace
		else workspace[pName].Position = Vector3.new(root.Position.X, ASK_HEIGHT - 4, root.Position.Z) end
	end)
end
local function _ask_hookCharAdded()
	if _ask_charConn then pcall(function() _ask_charConn:Disconnect() end) end
	_ask_charConn = LP.CharacterAdded:Connect(function(char)
		if not MS.AntiSpawnKill then return end
		task.spawn(function()
			char:WaitForChild("HumanoidRootPart", 10)
			task.wait(0.4)
			if MS.AntiSpawnKill then _ask_doTP(char) end
		end)
	end)
end
local function _ask_enable(on)
	MS.AntiSpawnKill = on
	if on then _ask_hookCharAdded()
	else
		if _ask_charConn then pcall(function() _ask_charConn:Disconnect() end); _ask_charConn = nil end
	end
	if _G.SaveSettings then _G.SaveSettings() end
end
L.AddToggle(xColR, "Enable Anti-Spawn Kill (Sky Safe)", MS.AntiSpawnKill == true, function(v) _ask_enable(v) end, nil)
L.AddButton(xColR, "Teleport Now (Anti-Spawn Kill)", function() _ask_doTP(nil); Notify("Anti-Spawn Kill: Teleported to safe altitude!", true) end)
task.spawn(function()
	if SU then return end
	if MS.AntiSpawnKill then _ask_hookCharAdded() end
end)

-- Spectate Player
L.AddSection(xColR, "Spectate Player")
local spectating = false
local spectateTarget = nil
local spectateIndex = 0
local function getSpectatePlayerList()
	local list = {}
	for _, p in ipairs(P:GetPlayers()) do
		if p ~= LP and p.Character and p.Character:FindFirstChildOfClass("Humanoid") then table.insert(list, p) end
	end
	return list
end
local function setCameraToSubject(targetPlayer)
	if not targetPlayer or not targetPlayer.Character then return false end
	local hum = targetPlayer.Character:FindFirstChildOfClass("Humanoid"); if not hum then return false end
	spectating = true; spectateTarget = targetPlayer
	workspace.CurrentCamera.CameraType = Enum.CameraType.Custom
	workspace.CurrentCamera.CameraSubject = hum
	Notify("Spectating: " .. targetPlayer.DisplayName .. " (@" .. targetPlayer.Name .. ")", true)
	return true
end
local function stopSpectatingPlayer()
	spectating = false; spectateTarget = nil
	local char = LP.Character; local hum = char and char:FindFirstChildOfClass("Humanoid")
	if hum then workspace.CurrentCamera.CameraType = Enum.CameraType.Custom; workspace.CurrentCamera.CameraSubject = hum end
	Notify("Stopped spectating", true)
end
L.AddButton(xColR, "Next Player (Spectate)", function()
	local list = getSpectatePlayerList()
	if #list == 0 then Notify("No other players found in server!", true); return end
	spectateIndex = (spectateIndex % #list) + 1
	setCameraToSubject(list[spectateIndex])
end)
L.AddTextBox(xColR, "Spectate by Name (min 3 chars)", "Enter name...", function(v)
	if string.len(v) < 3 then Notify("Please enter at least 3 characters", true); return end
	local query = string.lower(v)
	local matches = {}
	for _, p in ipairs(P:GetPlayers()) do
		if p ~= LP then
			local pName = string.lower(p.Name); local pDisp = string.lower(p.DisplayName)
			if string.sub(pName, 1, string.len(query)) == query or string.sub(pDisp, 1, string.len(query)) == query
				or string.find(pName, query, 1, true) or string.find(pDisp, query, 1, true) then
				table.insert(matches, p)
			end
		end
	end
	if #matches == 0 then Notify("No players found matching: " .. v, true); return end
	local nextIdx = 1
	if spectateTarget then
		for i, p in ipairs(matches) do if p == spectateTarget then nextIdx = (i % #matches) + 1; break end end
	end
	setCameraToSubject(matches[nextIdx])
end)
L.AddButton(xColR, "Stop Spectating", function()
	if spectating then stopSpectatingPlayer() else Notify("Not currently spectating anyone", true) end
end)
task.spawn(function()
	if not _G.HUB_INJECTED then repeat task.wait(1) until _G.HUB_INJECTED or SU end
	while not SU do
		task.wait(0.5)
		if spectating and spectateTarget then
			if not spectateTarget.Parent then stopSpectatingPlayer(); Notify("Spectate target left the server", true)
			elseif spectateTarget.Character then
				local hum = spectateTarget.Character:FindFirstChildOfClass("Humanoid")
				if not hum or hum.Health <= 0 then
					task.wait(1)
					if spectating and spectateTarget and spectateTarget.Character then
						local newHum = spectateTarget.Character:FindFirstChildOfClass("Humanoid")
						if newHum and newHum.Health > 0 then workspace.CurrentCamera.CameraSubject = newHum end
					end
				else if workspace.CurrentCamera.CameraSubject ~= hum then workspace.CurrentCamera.CameraSubject = hum end end
			end
		end
	end
end)

-- AddInfoCard helper (para Kunai TP / MyCode)
function L.AddInfoCard(page, height, mono)
	local New = L.New
	local row = New("Frame", {Size = UDim2.new(1, 0, 0, height), BackgroundColor3 = C.Card}, page)
	L.Round(row, 10); L.Stroke(row, C.Stroke, 1, 0.5)
	local lbl = New("TextLabel", {
		Size = UDim2.new(1, -28, 1, -16), Position = UDim2.new(0, 14, 0, 8), BackgroundTransparency = 1,
		Font = mono and Enum.Font.Code or Enum.Font.GothamMedium, TextSize = mono and 11 or 12,
		TextColor3 = C.Muted, TextWrapped = true, Text = "",
		TextXAlignment = Enum.TextXAlignment.Left,
		TextYAlignment = mono and Enum.TextYAlignment.Top or Enum.TextYAlignment.Center,
	}, row)
	return lbl, row
end

-- Kunai TP (Code)
L.AddSection(xColL, "Kunai TP (Code)")
;(function()
	local DETECTOR_PATH = "workspace.projectileparent.weewoo.clickpart.CLICKPART.ClickDetector"
	local DETECTOR_CHAIN = {"projectileparent","weewoo","clickpart","CLICKPART","ClickDetector"}
	if MS.BindKunaiTP == nil then MS.BindKunaiTP = "Backquote" end
	local clickDelay = math.clamp(tonumber(MS.KunaiTPDelay) or 0.05, 0, 1)
	local lastMethod = nil
	local function getTargetDetector()
		local node = workspace
		for _, name in ipairs(DETECTOR_CHAIN) do node = node:FindFirstChild(name); if not node then return nil end end
		return node
	end
	local function getCombatUpdateRemote()
		local char = LP.Character; if not char then return nil end
		local combat = char:FindFirstChild("combat"); if not combat then return nil end
		return combat:FindFirstChild("update")
	end
	local function sendMouse1(isDown)
		local remote = getCombatUpdateRemote()
		if remote then remote:FireServer("mouse1", isDown); return true end
		return false
	end
	local function emulateMouse1Click(delaySeconds)
		delaySeconds = delaySeconds or 0.05
		sendMouse1(true); task.wait(delaySeconds); sendMouse1(false)
	end
	local function fireDetector(detector)
		local attempts = {
			function() fireclickdetector(detector, detector.Parent) end,
			function() fireclickdetector(detector) end,
			function() fireclickdetector(detector, 0) end,
			function() fireclickdetector(detector, 0, "MouseClick") end,
			function() firesignal(detector.MouseClick, P.LocalPlayer) end,
		}
		for i, attempt in ipairs(attempts) do
			local ok = pcall(attempt)
			if ok then lastMethod = i; return true end
		end
		lastMethod = nil; return false
	end
	local statusLbl
	local function refreshStatus()
		if not statusLbl then return end
		local det = getTargetDetector() ~= nil; local rem = getCombatUpdateRemote() ~= nil
		statusLbl.Text = "ClickDetector: " .. (det and "Found" or "Not found")
			.. "   |   combat.update: " .. (rem and "Ready" or "Not found")
			.. "\nLast fire method: " .. (lastMethod and ("#" .. lastMethod) or "-")
	end
	local busy = false
	local function activate()
		if SU or busy then return end
		local detector = getTargetDetector()
		if not detector then Notify("[Kunai TP] ClickDetector not found at " .. DETECTOR_PATH, true); refreshStatus(); return end
		busy = true
		pcall(function()
			emulateMouse1Click(clickDelay)
			if not fireDetector(detector) then Notify("[Kunai TP] every fire method failed", true) end
		end)
		busy = false; refreshStatus()
	end
	statusLbl = L.AddInfoCard(xColL, 48, true)
	L.AddKeybindRowOnly(xColL, "Kunai TP Key", "BindKunaiTP", function() task.spawn(activate) end)
	L.AddButton(xColL, "Fire Kunai TP Now", function() task.spawn(activate) end)
	local delayRow
	delayRow = L.AddTextBox(xColL, "Mouse1 Click Delay (s)", "0.05", function(v)
		local n = tonumber(v)
		if n then clickDelay = math.clamp(n, 0, 1); MS.KunaiTPDelay = clickDelay; if _G.SaveSettings then _G.SaveSettings() end end
		local box = delayRow and delayRow:FindFirstChildOfClass("TextBox"); if box then box.Text = tostring(clickDelay) end
	end)
	refreshStatus()
	task.spawn(function()
		if not _G.HUB_INJECTED then repeat task.wait(1) until _G.HUB_INJECTED or SU end
		while not SU do refreshStatus(); task.wait(1) end
	end)
end)()

-- MyCode Viewer
L.AddSection(xColL, "MyCode Viewer")
;(function()
	local REFRESH_INTERVAL = 0.25
	local target = tostring(MS.MyCodeTarget or "")
	local autoRefresh = MS.MyCodeAuto ~= false
	local lastValue = nil
	if target ~= "" and MS.MyCodeLastFor == target and type(MS.MyCodeLast) == "string" and MS.MyCodeLast ~= "" then lastValue = MS.MyCodeLast end
	local log = {}; local conns = {}; local boundCode = nil; local boundPlayer = nil; local session = 0
	local statusText = "Enter a username."; local infoLbl
	local function clearConns() for _, c in ipairs(conns) do pcall(function() c:Disconnect() end) end; table.clear(conns) end
	local function render()
		if not infoLbl then return end
		local lines = {statusText, "mycode: " .. (lastValue ~= nil and lastValue or "-")}
		if #log > 0 then lines[#lines+1] = "-- history --"; for _, l in ipairs(log) do lines[#lines+1] = l end end
		infoLbl.Text = table.concat(lines, "\n")
	end
	local function setStatus(s) statusText = s; render() end
	local function pushValue(v)
		if v == lastValue then return end
		lastValue = v; table.insert(log, 1, os.date("%H:%M:%S") .. "  " .. v)
		if #log > 5 then table.remove(log) end
		MS.MyCodeLast = v; MS.MyCodeLastFor = target
		if _G.SaveSettings then pcall(_G.SaveSettings) end; render()
	end
	local function matches(p, lower) return p.Name:lower() == lower or p.DisplayName:lower() == lower end
	local function resolvePlayer(name)
		local lower = name:lower()
		for _, p in ipairs(P:GetPlayers()) do if matches(p, lower) then return p end end
		for _, p in ipairs(P:GetPlayers()) do
			if p.Name:lower():sub(1, #lower) == lower or p.DisplayName:lower():sub(1, #lower) == lower then return p end
		end
	end
	local function getCode(player)
		local statz = player:FindFirstChild("statz"); local ps = statz and statz:FindFirstChild("ps")
		local code = ps and ps:FindFirstChild("mycode")
		if code and code:IsA("StringValue") then return code end
	end
	local function bind(player)
		clearConns(); boundCode = nil; boundPlayer = player; session += 1
		local mySession = session; setStatus("Tracking " .. player.Name)
		local function attach()
			if SU or session ~= mySession then return end
			local code = getCode(player)
			if code and code ~= boundCode then
				boundCode = code; pushValue(code.Value)
				table.insert(conns, code:GetPropertyChangedSignal("Value"):Connect(function()
					if autoRefresh and not SU then pushValue(code.Value) end
				end))
			elseif not code and not boundCode then
				setStatus("Tracking " .. player.Name .. " (statz > ps > mycode not found yet)")
			end
		end
		attach()
		table.insert(conns, player.DescendantAdded:Connect(function() task.defer(attach) end))
		table.insert(conns, player.DescendantRemoving:Connect(function(d) if d == boundCode then boundCode = nil end end))
		table.insert(conns, player.AncestryChanged:Connect(function(_, parent)
			if not parent and session == mySession then setStatus(player.Name .. " left this server - showing last known value") end
		end))
		task.spawn(function()
			while not SU and player.Parent and session == mySession do
				if autoRefresh then attach(); if boundCode then pushValue(boundCode.Value) end end
				task.wait(REFRESH_INTERVAL)
			end
			if SU then clearConns() end
		end)
	end
	local function setTarget(name)
		name = tostring(name or ""):gsub("%s+", "")
		if name == "" then clearConns(); session += 1; target = ""; setStatus("Enter a username."); return end
		if name:lower() ~= target:lower() then lastValue, log = nil, {}; MS.MyCodeLast, MS.MyCodeLastFor = nil, nil end
		target = name; MS.MyCodeTarget = name
		if _G.SaveSettings then pcall(_G.SaveSettings) end
		local ok, player = pcall(resolvePlayer, name)
		if ok and player then bind(player)
		else
			clearConns(); boundCode, boundPlayer = nil, nil; session += 1
			setStatus(lastValue ~= nil and (name .. " not in this server - showing last known value")
				or (name .. " not in this server (cross-server lookup impossible), waiting..."))
		end
	end
	local _, tbCtl = L.AddTextBox(xColL, "Target Username", "Username", function(v) task.spawn(setTarget, v) end)
	if tbCtl and tbCtl.setSilent then tbCtl.setSilent(target) end
	infoLbl = L.AddInfoCard(xColL, 150, true)
	L.AddButton(xColL, "Copy mycode", function()
		local fn = setclipboard or toclipboard or set_clipboard
		if lastValue ~= nil and fn then pcall(fn, lastValue); Notify("[MyCode] copied: " .. lastValue, true)
		else Notify("[MyCode] nothing to copy yet", true) end
	end)
	L.AddToggle(xColL, "MyCode Auto Refresh", autoRefresh, function(v) autoRefresh = v and true or false; MS.MyCodeAuto = autoRefresh; if _G.SaveSettings then pcall(_G.SaveSettings) end end, nil)
	P.PlayerAdded:Connect(function(p)
		if SU or target == "" then return end
		if matches(p, target:lower()) then bind(p) end
	end)
	if target ~= "" then setTarget(target) else render() end
end)()
-- ===== FIM PARTE 17 =====

-- ============================================================================
-- ===== PARTE 18/22 =====
-- ABA MISC (parte 4): Slot Swapper v20
-- ============================================================================
L.AddSection(xColL, "Slot Swapper v20")
;(function()
	local ReplicatedStorage = game:GetService("ReplicatedStorage")
	local RunService = R
	local function defaultBind(key, val) if MS[key] == nil then MS[key] = val end end
	defaultBind("BindSlotWiper", "J"); defaultBind("BindSlotBack", "L"); defaultBind("BindSlotSwap", "K")

	local CONFIG = {
		SwapOrder = {"r","t","y","f","g","h","v","b","n"},
		WipeExclude = {wep=true,wep2=true,wep3=true},
		ClientOnlyFire = {c=true},
		ElementSlots = {"element1","element2","element3","element4"},
		KgSlots = {"kg1","kg2","kg3","kg4"},
		KeySlots = {"r","t","y","f","g","h","v","b","n"},
	}
	local options = {
		Move = (type(MS.SS_Move) == "string" and MS.SS_Move ~= "") and MS.SS_Move or "taijutsudodge",
		Delay = math.clamp(tonumber(MS.SS_Delay) or 0.02, 0, 0.5),
		AutoSwap = MS.SS_AutoSwap == true,
		FillAll = MS.SS_FillAll == true,
		AlwaysMove = MS.SS_AlwaysMove ~= false,
	}
	local function persistOptions()
		MS.SS_Move = options.Move; MS.SS_Delay = options.Delay; MS.SS_AutoSwap = options.AutoSwap
		MS.SS_FillAll = options.FillAll; MS.SS_AlwaysMove = options.AlwaysMove
		if _G.SaveSettings then _G.SaveSettings() end
	end
	local logLines = {}
	local logUpdate = function() end
	local function log(msg)
		msg = tostring(msg); table.insert(logLines, msg)
		while #logLines > 8 do table.remove(logLines, 1) end
		pcall(logUpdate)
	end
	local StartEvent = LP:WaitForChild("startevent", 10)
	pcall(function()
		if _G.Hub22_SS_SniffInstalled or not StartEvent or not hookmetamethod or not getnamecallmethod or not newcclosure then return end
		local old
		old = hookmetamethod(game, "__namecall", newcclosure(function(self, ...)
			if self == StartEvent and getnamecallmethod() == "FireServer" and not (checkcaller and checkcaller()) then
				local first = ...
				if first == "equipjutsu" and _G.Hub22_SS_OnGameEquip then task.defer(_G.Hub22_SS_OnGameEquip, ...) end
			end
			return old(self, ...)
		end))
		_G.Hub22_SS_SniffInstalled = true
	end)
	local function getKeys()
		local statz = LP:FindFirstChild("statz")
		return statz and statz:FindFirstChild("keys")
	end
	local moveCache = {}
	local function resolveMove(name)
		if not name or name == "" then return nil end
		local key = name:lower(); local c = moveCache[key]
		if c and c.Parent then return c end
		local all = ReplicatedStorage:FindFirstChild("alljutsu"); if not all then return nil end
		for _, folder in ipairs(all:GetChildren()) do
			local m = folder:FindFirstChild(name)
			if m and not m:IsA("Folder") then moveCache[key]=m; return m end
		end
		for _, folder in ipairs(all:GetChildren()) do
			for _, m in ipairs(folder:GetChildren()) do
				if m.Name:lower()==key and not m:IsA("Folder") then moveCache[key]=m; return m end
			end
		end
		for _, m in ipairs(all:GetDescendants()) do
			if m.Name:lower()==key and not m:IsA("Folder") then moveCache[key]=m; return m end
		end
		return nil
	end
	local function resolveInput(text)
		text = (tostring(text or ""):gsub("^%s+",""):gsub("%s+$",""))
		if text == "" then return nil end
		if text:find("%.") then
			local parts = string.split(text, ".")
			local i = 1
			if parts[i] and parts[i]:lower() == "game" then i+=1 end
			if parts[i] and parts[i]:lower() == "replicatedstorage" then i+=1 end
			local cur = ReplicatedStorage
			for j = i, #parts do cur = cur and cur:FindFirstChild(parts[j]) end
			if cur and cur ~= ReplicatedStorage then return cur end
			text = parts[#parts]
		end
		return resolveMove(text)
	end
	local function slotMap(keys)
		local map = {}
		for _, v in ipairs(keys:GetChildren()) do if v:IsA("StringValue") then map[v.Name:lower()] = v end end
		return map
	end
	local function findSlot(keys, nm)
		if not keys or not nm then return nil end
		local v = keys:FindFirstChild(nm); if v and v:IsA("StringValue") then return v end
		return slotMap(keys)[tostring(nm):lower()]
	end
	local function cooldownOf(v) local cd = v:FindFirstChild("cooldown"); return cd and tonumber(cd.Value) or 0 end

	local wiped = false; local wipeArmed = false; local moveSlots = {}; local lastIndex = 0
	local handled = {}; local fillTried = {}; local clearToken = {}; local restoring = false
	local restoreStart, restoreStep = 0, ""; local swapperTouched = {}
	local pendingWipe = false; local opGen = 0; local busy = false
	local refreshLabels = function() end
	local queued, queueOrder = {}, {}
	local function run(kind, fn)
		if busy then
			if not queued[kind] then queued[kind]=true; table.insert(queueOrder,{kind=kind,fn=fn}) end
			return
		end
		busy = true
		local ok, err = xpcall(fn, function(e) return tostring(e).."\n"..debug.traceback() end)
		busy = false
		if not ok then log("ERROR: "..(tostring(err):match("[^\n]+") or "?")) end
		pcall(refreshLabels)
		local nxt = table.remove(queueOrder, 1)
		if nxt then queued[nxt.kind]=nil; task.defer(run, nxt.kind, nxt.fn) end
	end
	local function fire(slotName, move)
		if not StartEvent then return false end
		local slot = tostring(slotName):lower()
		local ok = pcall(function() if move==nil then StartEvent:FireServer("equipjutsu", slot) else StartEvent:FireServer("equipjutsu", slot, move) end end)
		return ok
	end
	local function pushBloodlineToServer(elemN, bloodlineName)
		if not StartEvent or not elemN or elemN=="" or not bloodlineName or bloodlineName=="" then return false end
		local slotId = elemN:gsub("^element","e")
		return pcall(function() StartEvent:FireServer("kgbag", slotId, bloodlineName) end)
	end
	local baseline = {}; local baseObj = {}
	local function swapMoveLower()
		local m = resolveInput(options.Move); if m then return m.Name:lower() end
		local last = tostring(options.Move or ""):match("([^%.]+)%s*$")
		return last and last ~= "" and last:lower() or nil
	end
	local function captureBaseline()
		local statz = LP:WaitForChild("statz", 8); local keys = statz and statz:WaitForChild("keys", 8)
		if not keys then return end
		for _, v in ipairs(keys:GetChildren()) do
			if v:IsA("StringValue") and not CONFIG.WipeExclude[v.Name:lower()] then
				if CONFIG.ClientOnlyFire[v.Name:lower()] or v.Value ~= "" then baseline[v.Name] = v.Value end
			end
		end
	end
	do
		local store = _G.Hub22_SS_Baseline
		if type(store)=="table" and store.uid==LP.UserId and type(store.map)=="table" then baseline = store.map
		else captureBaseline(); _G.Hub22_SS_Baseline = {uid=LP.UserId, map=baseline} end
	end
	_G.Hub22_SS_OnGameEquip = function(...)
		if wiped or restoring then return end
		local _, slot, move = ...
		local keys = getKeys(); local v = keys and slot and findSlot(keys, slot)
		if not v or CONFIG.WipeExclude[v.Name:lower()] then return end
		if CONFIG.ClientOnlyFire[v.Name:lower()] then return end
		if typeof(move)=="Instance" then baseline[v.Name]=move.Name; baseObj[v.Name]=move
		else baseline[v.Name]=nil; baseObj[v.Name]=nil end
	end
	local function detectLoadout()
		local statz = LP:FindFirstChild("statz"); if not statz then return nil end
		local main = statz:FindFirstChild("main"); local keys = statz:FindFirstChild("keys")
		if not main or not keys then return nil end
		local out = {elements={}, kgs={}, jutsus={}}
		for _, nm in ipairs(CONFIG.ElementSlots) do local v = main:FindFirstChild(nm); out.elements[nm] = v and tostring(v.Value) or "" end
		for _, nm in ipairs(CONFIG.KgSlots) do local v = main:FindFirstChild(nm); out.kgs[nm] = v and tostring(v.Value) or "" end
		for _, slot in ipairs(CONFIG.KeySlots) do
			local v = findSlot(keys, slot)
			if v and v.Value ~= "" then local obj = resolveMove(v.Value); if obj then table.insert(out.jutsus, {name=v.Value, obj=obj, slot=slot}) end end
		end
		return out
	end
	local wipeCount = 0
	local function wipeSet()
		if restoring then pendingWipe=true; return end
		local keys = getKeys(); if not keys then log("keys folder not found"); return end
		opGen+=1; local myGen=opGen; moveSlots,lastIndex={},0; handled,fillTried,clearToken={},{},{}
		wiped=true; wipeArmed=true; wipeCount+=1
		local detected = detectLoadout() or {elements={},kgs={},jutsus={}}
		local statz = LP:FindFirstChild("statz"); local main = statz and statz:FindFirstChild("main")
		local pushedElements = {}
		if main then
			for _, nm in ipairs(CONFIG.ElementSlots) do
				local v=main:FindFirstChild(nm); local want=detected.elements[nm]
				if v and want ~= "" then pcall(function() v.Value=want end); table.insert(pushedElements,{slot=nm,name=want}) end
			end
			for _, nm in ipairs(CONFIG.KgSlots) do
				local v=main:FindFirstChild(nm); local want=detected.kgs[nm]
				if v and want ~= "" then pcall(function() v.Value=want end) end
			end
		end
		local blanks={}
		for _, v in ipairs(keys:GetChildren()) do
			if v:IsA("StringValue") and not CONFIG.WipeExclude[v.Name:lower()] and v.Value~="" then table.insert(blanks,v) end
		end
		task.spawn(function()
			task.wait(0.35)
			for _, e in ipairs(pushedElements) do
				if opGen~=myGen then return end
				pushBloodlineToServer(e.slot,e.name); if options.Delay>0 then task.wait(options.Delay) end
			end
			task.wait(0.35)
			for _, v in ipairs(blanks) do
				if opGen~=myGen then return end
				if CONFIG.ClientOnlyFire[v.Name:lower()] then v.Value="" else fire(v.Name,nil) end
				if options.Delay>0 then task.wait(options.Delay) end
			end
		end)
		for _, v in ipairs(blanks) do v.Value="" end
		log("wipe #"..wipeCount..": "..#blanks.." slot(s) cleared"); pcall(refreshLabels)
	end
	local function lingerClear(v, val)
		task.spawn(function()
			local t0=os.clock()
			while os.clock()-t0 < 180 and v.Parent and not wiped do
				if v.Value~=val then return end
				if cooldownOf(v)<=0 then fire(v.Name,nil) end; task.wait(0.4)
			end
		end)
	end
	local function bringBack()
		if restoring then return end
		restoring=true; restoreStart,restoreStep=os.clock(),"start"; opGen+=1
		local mine,wasWiped=moveSlots,wiped; moveSlots,lastIndex={},0
		handled,fillTried,clearToken={},{},{}; wiped=false; wipeArmed=false
		pcall(refreshLabels)
		task.spawn(function()
			local ok = xpcall(function()
				local keys=getKeys(); if not keys then error("keys folder not found",0) end
				local clears,equips,clientRestores,unresolved={},{},{},0
				for _, v in ipairs(keys:GetChildren()) do
					if v:IsA("StringValue") and not CONFIG.WipeExclude[v.Name:lower()] then
						if baseline[v.Name]==nil and v.Value~="" then table.insert(clears,v) end
					end
				end
				for name,saved in pairs(baseline) do
					local v=findSlot(keys,name)
					if v then
						if CONFIG.ClientOnlyFire[name:lower()] then
							if v.Value~=saved then table.insert(clientRestores,{v=v,saved=saved}) end
						elseif v.Value:lower()~=saved:lower() then
							local obj=baseObj[name]; if not (obj and obj.Parent) then obj=resolveMove(saved); baseObj[name]=obj end
							if obj then table.insert(equips,{v=v,obj=obj,saved=saved}) else unresolved+=1; v.Value=saved end
						end
					end
				end
				for _, v in ipairs(clears) do
					if CONFIG.ClientOnlyFire[v.Name:lower()] then v.Value="" else fire(v.Name,nil) end
					if options.Delay>0 then task.wait(options.Delay) end
				end
				for _, cr in ipairs(clientRestores) do cr.v.Value=cr.saved end
				for _, e in ipairs(equips) do fire(e.v.Name,e.obj); if options.Delay>0 then task.wait(options.Delay) end end
				local function missing()
					local r={}; for _, e in ipairs(equips) do if e.v.Value:lower()~=e.saved:lower() then table.insert(r,e) end end; return r
				end
				for round=1,2 do
					local t0=os.clock()
					repeat if #missing()==0 then break end; task.wait(0.05) until os.clock()-t0>0.7
					local p=missing(); if #p==0 then break end
					if round==1 then for _, e in ipairs(p) do fire(e.v.Name,e.obj); if options.Delay>0 then task.wait(options.Delay) end end end
				end
				local p=missing(); local confirmed=#equips-#p
				for _, e in ipairs(p) do e.v.Value=e.saved end
				for _, v in ipairs(clears) do if v.Value~="" then lingerClear(v,v.Value) end end
				log("restored: "..confirmed.."/"..#equips.." confirmed")
			end, function(e) return tostring(e).."\n"..debug.traceback() end)
			if not ok then log("restore ERROR"); moveSlots,wiped=mine,wasWiped end
			restoring=false; restoreStep="done"; pcall(refreshLabels)
			if pendingWipe then pendingWipe=false; task.spawn(wipeSet) end
		end)
	end
	local function holds(v,moveObj) return v.Value:lower()==moveObj.Name:lower() end
	local function waitValue(pred,timeout)
		local t0=os.clock(); while os.clock()-t0<timeout do if pred() then return true end; task.wait(0.03) end; return pred()
	end
	local function equipConfirmed(v,moveObj)
		clearToken[v]=(clearToken[v] or 0)+1
		if holds(v,moveObj) then return true end
		fire(v.Name,moveObj)
		if waitValue(function() return holds(v,moveObj) end,0.45) then return true end
		task.wait(0.05); fire(v.Name,moveObj)
		return waitValue(function() return holds(v,moveObj) end,0.6)
	end
	local function clearSlot(v,moveObj)
		fire(v.Name,nil)
		if waitValue(function() return v.Value=="" end,0.3) then return true end
		return false
	end
	local function swapMove(auto)
		run("swap",function()
			if not wiped then log("turn the wiper ON first"); return end
			local keys=getKeys(); if not keys then return end
			local moveObj=resolveInput(options.Move); if not moveObj then log("move not found: "..tostring(options.Move)); return end
			local moveName=moveObj.Name; local map=slotMap(keys)
			local order={}; for _, nm in ipairs(CONFIG.SwapOrder) do if map[nm] then table.insert(order,nm) end end
			if #order==0 then log("no swap slots found"); return end
			if options.FillAll then
				local now,placed,have=os.clock(),0,0
				for _, nm in ipairs(order) do
					local v=map[nm]
					if holds(v,moveObj) then have+=1; moveSlots[nm]=true
					elseif not (auto and fillTried[nm] and now-fillTried[nm]<4) then
						fillTried[nm]=now
						if cooldownOf(v)<=0 and equipConfirmed(v,moveObj) then moveSlots[nm]=true; swapperTouched[nm]=true; placed+=1; have+=1; log(moveName.." -> "..nm:upper()) end
					end
				end
				return
			end
			local spent,keep,holderNow={},nil,{}
			for i,nm in ipairs(order) do
				local v=map[nm]
				if holds(v,moveObj) then
					holderNow[nm]=true; local cd=cooldownOf(v)
					if cd<=0 then handled[nm]=nil end
					if cd>0 then if not handled[nm] then table.insert(spent,{i=i,nm=nm,v=v,cd=cd}) end
					elseif options.AlwaysMove then table.insert(spent,{i=i,nm=nm,v=v,cd=0})
					else keep=keep or i end
				else handled[nm]=nil; moveSlots[nm]=nil end
			end
			local spentIdx
			for _, sp in ipairs(spent) do spentIdx=spentIdx or sp.i; clearSlot(sp.v,moveObj); handled[sp.nm]=true; moveSlots[sp.nm]=nil end
			if keep then return end
			local startAt=spentIdx or lastIndex; local placed,rejected=0,0
			for step=1,#order do
				local idx=((startAt+step-1) % #order)+1; local nm=order[idx]; local v=map[nm]
				if not holderNow[nm] then
					if cooldownOf(v)>0 then
					else
						local ok=false
						for attempt=1,3 do if equipConfirmed(v,moveObj) then ok=true; break end; task.wait(0.4) end
						if ok then moveSlots[nm]=true; swapperTouched[nm]=true; lastIndex=idx; placed+=1; log(moveName.." -> "..nm:upper()); break
						else rejected+=1; if rejected>=3 then break end end
					end
				end
			end
		end)
	end
	local function autoEquip(v,moveObj)
		run("auto",function()
			if not wiped or not wipeArmed then return end
			if not v.Parent or holds(v,moveObj) then return end
			fire(v.Name,moveObj); local t0=os.clock()
			while os.clock()-t0<0.4 and v.Parent and not holds(v,moveObj) do task.wait(0.03) end
			if v.Parent and not holds(v,moveObj) then fire(v.Name,moveObj) end
			if v.Parent and holds(v,moveObj) then swapperTouched[v.Name:lower()]=true; moveSlots[v.Name:lower()]=true end
		end)
	end
	do
		local acc=0; local conn
		conn = R.Heartbeat:Connect(function(dt)
			if SU then conn:Disconnect(); return end
			acc+=dt; if acc<0.03 then return end; acc=0
			if not options.AutoSwap or not wiped or not wipeArmed or busy then return end
			if restoring then return end
			local keys=getKeys(); if not keys then return end
			local moveObj=resolveInput(options.Move); if not moveObj then return end
			local map=slotMap(keys)
			local present=false
			for _, nm in ipairs(CONFIG.SwapOrder) do local v=map[nm]; if v and holds(v,moveObj) then present=true; break end end
			if options.FillAll then
				local now=os.clock()
				for _, nm in ipairs(CONFIG.SwapOrder) do
					local v=map[nm]
					if v and not holds(v,moveObj) and not (fillTried[nm] and now-fillTried[nm]<3) and cooldownOf(v)<=0 then
						fillTried[nm]=now; task.spawn(autoEquip,v,moveObj); return
					end
				end
				return
			end
			if present then return end
			for _, nm in ipairs(CONFIG.SwapOrder) do
				local v=map[nm]
				if v and v:FindFirstChild("cooldown") and cooldownOf(v)<=0 then task.spawn(autoEquip,v,moveObj); return end
			end
		end)
	end

	local statusCard = L.AddInfoCard(xColL, 60, true)
	local statusLbl = statusCard:FindFirstChildWhichIsA("TextLabel")
	refreshLabels = function()
		if not statusLbl then return end
		local state = restoring and "Restoring..." or (wiped and "ON  —  set wiped" or "OFF  —  set untouched")
		local where = {}; for nm in pairs(moveSlots) do table.insert(where, nm:upper()) end; table.sort(where)
		statusLbl.Text = "Wiper: "..state.."\nSwapper: "..(#where>0 and table.concat(where,", ") or "—")
		statusLbl.TextColor3 = wiped and Color3.fromRGB(90,210,130) or C.Muted
	end
	L.BindsRegistry["BindSlotWiper"] = {Name="Wiper (Slot Swapper)", IsToggle=false}
	L.BindHandlers["BindSlotWiper"]  = {press=function() task.spawn(wipeSet) end}
	L.AddKeybindRowOnly(xColL, "Bind: Wiper (wipe loadout)", "BindSlotWiper", function() task.spawn(wipeSet) end)
	L.BindsRegistry["BindSlotBack"] = {Name="Bring Back (Slot Swapper)", IsToggle=false}
	L.BindHandlers["BindSlotBack"]  = {press=function() task.spawn(bringBack) end}
	L.AddKeybindRowOnly(xColL, "Bind: Bring Back (restore loadout)", "BindSlotBack", function() task.spawn(bringBack) end)
	L.AddButton(xColL, "WIPE NOW", function() task.spawn(wipeSet) end)
	L.AddButton(xColL, "BRING BACK NOW", function() task.spawn(bringBack) end)

	local logCard = L.AddInfoCard(xColL, 90, true)
	local logLbl = logCard:FindFirstChildWhichIsA("TextLabel")
	logUpdate = function() if logLbl then logLbl.Text = table.concat(logLines,"\n") end end
	L.AddKeybindRowOnly(xColL, "Bind: Slot Swapper (swap move)", "BindSlotSwap", function()
		if not wipeArmed then wipeArmed=true; log("auto armed by manual swap") end
		task.spawn(swapMove)
	end)
	L.AddButton(xColL, "SWAP NOW", function()
		if not wipeArmed then wipeArmed=true; log("auto armed by manual swap") end
		task.spawn(swapMove)
	end)
	L.AddTextBox(xColL, "Swap Move (name or path)", options.Move, function(v)
		local t = v:match("^%s*(.-)%s*$")
		if t ~= "" then options.Move = t; persistOptions(); log(resolveInput(t) and ("move set: "..t) or ("warning: '"..t.."' not found")) end
	end)
	L.AddTextBox(xColL, "Remote Delay (s, 0 - 0.5)", tostring(options.Delay), function(v)
		local n=tonumber(v); if n then options.Delay=math.clamp(n,0,0.5); persistOptions() end
	end)
	L.AddToggle(xColL, "Auto Swap (presence-based)", options.AutoSwap, function(v) options.AutoSwap=v; persistOptions() end, nil)
	L.AddToggle(xColL, "Fill All Slots", options.FillAll, function(v) options.FillAll=v; persistOptions() end, nil)
	L.AddToggle(xColL, "Always Move (clear ready slots too)", options.AlwaysMove, function(v) options.AlwaysMove=v; persistOptions() end, nil)
	L.AddButton(xColL, "Dump Keys (console)", function()
		local keys=getKeys(); if not keys then return end
		local parts={}
		for _, nm in ipairs(CONFIG.SwapOrder) do
			local v=findSlot(keys,nm)
			if v and v:IsA("ValueBase") then table.insert(parts, nm:upper().."='"..tostring(v.Value).."'/"..cooldownOf(v)) end
		end
		log(table.concat(parts," "))
	end)
	L.AddButton(xColL, "Reset Slot Swapper State", function()
		busy=false; wiped=false; wipeArmed=false; restoring=false; restoreStep="reset"; pendingWipe=false; opGen+=1
		moveSlots,lastIndex={},0; queued,queueOrder={},{}; handled,fillTried,clearToken={},{},{}
		pcall(refreshLabels); log("state reset (slot values untouched)")
	end)
	task.spawn(function() while not SU do task.wait(0.5); pcall(refreshLabels) end end)
	refreshLabels()
	log("loaded. Wipe/BringBack/Swap — binds in gear icons above")
end)()
-- ===== FIM PARTE 18 =====-- ============================================================================
-- ===== PARTE 19/22 =====
-- ABA MISC (parte 5): Jutsu Swapper (V / B / N Sets)
-- ============================================================================
L.AddSection(xColR, "Jutsu Swapper (V / B / N Sets)")
;(function()
	local ReplicatedStorage = game:GetService("ReplicatedStorage")
	local New = L.New
	local SLOTS = {"V", "B", "N"}
	local SLOT_COL = {V = Color3.fromRGB(215, 50, 50), B = Color3.fromRGB(225, 75, 30), N = Color3.fromRGB(45, 155, 215)}
	local MAX_SETS = 30
	local S = {
		sets = {}, active = 1, capture = MS.JS_Capture ~= false,
		editing = nil, renaming = nil, listen = nil, log = "ready - equip a jutsu in V / B / N to capture it",
	}
	local function validKey(name)
		if type(name) ~= "string" or name == "" or #name > 24 then return false end
		local ok, item = pcall(function() return Enum.KeyCode[name] end)
		return ok and item ~= nil
	end
	do
		local raw = MS.JS_Sets
		if type(raw) == "table" then
			for _, e in ipairs(raw) do
				if type(e) == "table" and #S.sets < MAX_SETS then
					local set = {
						name = (type(e.name) == "string" and e.name ~= "") and e.name:sub(1, 32) or ("Set " .. (#S.sets + 1)),
						key = validKey(e.key) and e.key or nil, slots = {},
					}
					if type(e.slots) == "table" then
						for _, sc in ipairs(SLOTS) do
							local sd = e.slots[sc]
							if type(sd) == "table" and type(sd.j) == "string" and type(sd.a) == "string" then
								set.slots[sc] = {j = sd.j, a = sd.a}
							end
						end
					end
					table.insert(S.sets, set)
				end
			end
		end
		if #S.sets == 0 then table.insert(S.sets, {name = "Set 1", key = "F1", slots = {}}) end
		S.active = math.clamp(math.floor(tonumber(MS.JS_Active) or 1), 1, #S.sets)
	end
	local function save()
		local out = {}
		for _, set in ipairs(S.sets) do
			local e = {name = set.name, slots = {}}
			if set.key then e.key = set.key end
			for _, sc in ipairs(SLOTS) do
				local sd = set.slots[sc]
				if sd then e.slots[sc] = {j = sd.j, a = sd.a} end
			end
			table.insert(out, e)
		end
		MS.JS_Sets = out; MS.JS_Active = S.active; MS.JS_Capture = S.capture
		if _G.SaveSettings then _G.SaveSettings() end
	end

	local statusLbl
	local function refreshStatus()
		if not statusLbl then return end
		local set = S.sets[S.active]
		statusLbl.Text = "Capture: " .. (S.capture and "ON" or "OFF") .. "   |   Active set: " .. (set and set.name or "-") .. "\n" .. S.log
		statusLbl.TextColor3 = S.capture and C.Text or C.Muted
	end
	local function log(msg) S.log = tostring(msg); refreshStatus() end
	local function getSE() return LP:FindFirstChild("startevent") end
	local function resolve(sd)
		if sd.inst and sd.inst.Parent then return sd.inst end
		local all = ReplicatedStorage:FindFirstChild("alljutsu"); if not all then return nil end
		local folder = all:FindFirstChild(sd.j); local m = folder and folder:FindFirstChild(sd.a)
		if not m then m = all:FindFirstChild(sd.a, true) end
		if m and not m:IsA("Folder") then sd.inst = m; return m end
		return nil
	end
	local function equipSlot(sd, sc)
		if not sd then log(sc .. " is empty"); return false end
		local se = getSE(); if not se then log("startevent not found"); return false end
		local inst = resolve(sd); if not inst then log("cannot find " .. sd.j .. " / " .. sd.a); return false end
		local ok = pcall(function() se:FireServer("equipjutsu", string.lower(sc), inst) end)
		if ok then log(sc .. " -> " .. sd.j .. " / " .. sd.a); return true end
		return false
	end
	local equipToken = 0
	local function equipSet(idx)
		local set = S.sets[idx]; if not set then return end
		equipToken += 1; local mine = equipToken
		task.spawn(function()
			local n = 0
			for _, sc in ipairs(SLOTS) do
				if SU or equipToken ~= mine then return end
				if set.slots[sc] then if equipSlot(set.slots[sc], sc) then n += 1 end; task.wait(0.13) end
			end
			if equipToken == mine then log("set loaded: " .. set.name .. " (" .. n .. " slot(s))") end
		end)
	end

	local render
	local function makeBtn(parent, text, w, bg, tc)
		local b = New("TextButton", {
			Size = UDim2.new(0, w, 0, 24), BackgroundColor3 = bg or C.Panel, AutoButtonColor = false,
			Font = Enum.Font.GothamBold, TextSize = 10, TextColor3 = tc or C.Text, Text = text,
		}, parent)
		L.Round(b, 7); L.Hover(b, bg or C.Panel, C.Purple)
		return b
	end
	statusLbl = L.AddInfoCard(xColR, 52)
	L.AddToggle(xColR, "Jutsu Capture (REC)", S.capture, function(v) S.capture = v; save(); refreshStatus() end, nil)
	L.AddButton(xColR, "New Jutsu Set", function()
		if #S.sets >= MAX_SETS then log("limit reached"); return end
		local used = {}; for _, s in ipairs(S.sets) do if s.key then used[s.key] = true end end
		local key; for i = 1, 9 do if not used["F" .. i] then key = "F" .. i; break end end
		table.insert(S.sets, {name = "Set " .. (#S.sets + 1), key = key, slots = {}})
		S.editing = #S.sets; S.active = #S.sets; S.renaming = nil
		save(); render(); refreshStatus()
	end)

	local list = New("Frame", {Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1}, xColR)
	New("UIListLayout", {Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder}, list)

	render = function()
		for _, c in ipairs(list:GetChildren()) do if c:IsA("GuiObject") then c:Destroy() end end
		for idx, set in ipairs(S.sets) do
			local editing = (S.editing == idx); local isActive = (S.active == idx)
			local card = New("Frame", {Name = "JSet" .. idx, Size = UDim2.new(1, 0, 0, 48), AutomaticSize = Enum.AutomaticSize.Y, BackgroundColor3 = C.Card, LayoutOrder = idx}, list)
			L.Round(card, 10); L.Stroke(card, C.Stroke, 1, 0.5)
			New("UIListLayout", {SortOrder = Enum.SortOrder.LayoutOrder}, card)
			local head = New("Frame", {Size = UDim2.new(1, 0, 0, 48), BackgroundTransparency = 1, LayoutOrder = 1}, card)
			if isActive then
				local bar = New("Frame", {Size = UDim2.new(0, 3, 0, 24), Position = UDim2.new(0, 0, 0.5, -12), BackgroundColor3 = C.Purple, BorderSizePixel = 0}, head)
				L.Round(bar, 2)
			end
			for i, sc in ipairs(SLOTS) do
				local dot = New("Frame", {Size = UDim2.new(0, 20, 0, 20), Position = UDim2.new(0, 12 + (i - 1) * 24, 0.5, -10), BackgroundColor3 = set.slots[sc] and SLOT_COL[sc] or C.Off, BorderSizePixel = 0}, head)
				L.Round(dot, 10)
				New("TextLabel", {Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, TextSize = 9, TextColor3 = Color3.new(1, 1, 1), Text = sc}, dot)
			end
			local nameBtn = New("TextButton", {Size = UDim2.new(1, -240, 1, 0), Position = UDim2.new(0, 90, 0, 0), BackgroundTransparency = 1, AutoButtonColor = false, Font = Enum.Font.GothamMedium, TextSize = 13, TextColor3 = C.Text, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Text = set.name .. (isActive and "   (active)" or "")}, head)
			nameBtn.MouseButton1Click:Connect(function() S.active = idx; save(); render(); refreshStatus() end)
			local listening = (S.listen == idx)
			local chip = New("TextButton", {Size = UDim2.new(0, 0, 0, 22), AutomaticSize = Enum.AutomaticSize.X, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -72, 0.5, 0), BackgroundColor3 = listening and C.Purple or C.Panel, AutoButtonColor = false, Font = Enum.Font.GothamBold, TextSize = 10, TextColor3 = listening and C.AccentText or C.Muted, Text = listening and "press a key..." or (set.key or "Set key")}, head)
			L.Round(chip, 7); New("UIPadding", {PaddingLeft = UDim.new(0, 9), PaddingRight = UDim.new(0, 9)}, chip)
			chip.MouseButton1Click:Connect(function() S.listen = (S.listen == idx) and nil or idx; IB = S.listen ~= nil; render() end)
			local editBtn = makeBtn(head, editing and "DONE" or "EDIT", 52, editing and C.Purple or C.Panel, editing and C.AccentText or C.Text)
			editBtn.AnchorPoint = Vector2.new(1, 0.5); editBtn.Position = UDim2.new(1, -12, 0.5, 0)
			editBtn.MouseButton1Click:Connect(function() S.editing = editing and nil or idx; S.renaming = nil; render() end)
			if editing then
				local panel = New("Frame", {Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = 2}, card)
				New("UIListLayout", {Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder}, panel)
				New("UIPadding", {PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12), PaddingBottom = UDim.new(0, 12)}, panel)
				for si, sc in ipairs(SLOTS) do
					local sd = set.slots[sc]
					local r = New("Frame", {Size = UDim2.new(1, 0, 0, 26), BackgroundTransparency = 1, LayoutOrder = si}, panel)
					local badge = New("Frame", {Size = UDim2.new(0, 20, 0, 20), Position = UDim2.new(0, 0, 0.5, -10), BackgroundColor3 = sd and SLOT_COL[sc] or C.Off, BorderSizePixel = 0}, r)
					L.Round(badge, 10)
					New("TextLabel", {Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, TextSize = 9, TextColor3 = Color3.new(1, 1, 1), Text = sc}, badge)
					New("TextLabel", {Size = UDim2.new(1, -150, 1, 0), Position = UDim2.new(0, 30, 0, 0), BackgroundTransparency = 1, Font = Enum.Font.GothamMedium, TextSize = 12, TextColor3 = sd and C.Text or C.Muted, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Text = sd and (sd.j .. " / " .. sd.a) or "empty"}, r)
					local eq = makeBtn(r, "EQUIP", 52, C.Purple, C.AccentText); eq.AnchorPoint = Vector2.new(1, 0.5); eq.Position = UDim2.new(1, 0, 0.5, 0)
					eq.MouseButton1Click:Connect(function() equipSlot(set.slots[sc], sc) end)
					local clr = makeBtn(r, "CLEAR", 52); clr.AnchorPoint = Vector2.new(1, 0.5); clr.Position = UDim2.new(1, -58, 0.5, 0)
					clr.MouseButton1Click:Connect(function() set.slots[sc] = nil; save(); render() end)
				end
				local acts = New("Frame", {Size = UDim2.new(1, 0, 0, 28), BackgroundTransparency = 1, LayoutOrder = 4}, panel)
				New("UIListLayout", {FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder}, acts)
				local function act(text, order, bg, tc) local b = makeBtn(acts, text, 0, bg, tc); b.Size = UDim2.new(0.2, -5, 1, 0); b.LayoutOrder = order; return b end
				local loadB = act("LOAD SET", 1, C.Purple, C.AccentText); local actB = act("USE", 2)
				local renB = act("RENAME", 3); local cpB = act("COPY", 4); local delB = act("DELETE", 5, C.Panel, C.Pink)
				loadB.MouseButton1Click:Connect(function() S.active = idx; save(); equipSet(idx); render() end)
				actB.MouseButton1Click:Connect(function() S.active = idx; save(); render(); refreshStatus(); log("capturing into " .. set.name) end)
				renB.MouseButton1Click:Connect(function() S.renaming = (S.renaming == idx) and nil or idx; render() end)
				cpB.MouseButton1Click:Connect(function()
					if #S.sets >= MAX_SETS then log("limit reached"); return end
					local cp = {name = (set.name .. " (copy)"):sub(1, 32), key = nil, slots = {}}
					for _, sc in ipairs(SLOTS) do local sd = set.slots[sc]; if sd then cp.slots[sc] = {j = sd.j, a = sd.a} end end
					table.insert(S.sets, cp); save(); render()
				end)
				local delArmed = false
				delB.MouseButton1Click:Connect(function()
					if not delArmed then delArmed = true; delB.Text = "SURE?"; task.delay(2.5, function() if delB.Parent then delArmed = false; delB.Text = "DELETE" end end); return end
					table.remove(S.sets, idx)
					if #S.sets == 0 then table.insert(S.sets, {name = "Set 1", key = "F1", slots = {}}) end
					S.editing, S.renaming, S.listen = nil, nil, nil; IB = false
					if S.active > idx or S.active > #S.sets then S.active = math.max(1, S.active - 1) end
					S.active = math.clamp(S.active, 1, #S.sets); save(); render(); refreshStatus()
				end)
				if S.renaming == idx then
					local rr = New("Frame", {Size = UDim2.new(1, 0, 0, 28), BackgroundTransparency = 1, LayoutOrder = 5}, panel)
					local box = New("TextBox", {Size = UDim2.new(1, -60, 1, 0), BackgroundColor3 = C.Panel, TextColor3 = C.Text, Font = Enum.Font.GothamMedium, TextSize = 12, Text = set.name, PlaceholderText = "New name...", PlaceholderColor3 = C.Muted, ClearTextOnFocus = false, TextXAlignment = Enum.TextXAlignment.Left}, rr)
					L.Round(box, 7); New("UIPadding", {PaddingLeft = UDim.new(0, 8)}, box)
					local ok = makeBtn(rr, "OK", 52, C.Purple, C.AccentText); ok.AnchorPoint = Vector2.new(1, 0.5); ok.Position = UDim2.new(1, 0, 0.5, 0)
					local function confirm()
						local t = (box.Text or ""):gsub("%c", ""):gsub("^%s+", ""):gsub("%s+$", "")
						if #t > 0 then set.name = t:sub(1, 32) end
						S.renaming = nil; save(); render(); refreshStatus()
					end
					ok.MouseButton1Click:Connect(confirm)
					box.FocusLost:Connect(function(enter) if enter then confirm() end end)
				end
			end
		end
	end

	local function onEquip(_, slot, move)
		if not S.capture or type(slot) ~= "string" or typeof(move) ~= "Instance" then return end
		local sc = string.upper(slot); if sc ~= "V" and sc ~= "B" and sc ~= "N" then return end
		local set = S.sets[S.active]; if not set then return end
		local j = (move.Parent and move.Parent.Name) or "Unknown"
		set.slots[sc] = {j = j, a = move.Name, inst = move}
		save(); render(); log("captured " .. sc .. " <- " .. j .. " / " .. move.Name .. "  [" .. set.name .. "]")
	end
	_G.Hub22_JS_OnEquip = onEquip
	local hooked = false
	if _G.Hub22_SS_SniffInstalled then
		local prev = _G.Hub22_SS_OnGameEquip
		_G.Hub22_SS_OnGameEquip = function(...)
			pcall(function(...) if _G.Hub22_JS_OnEquip then _G.Hub22_JS_OnEquip(...) end end, ...)
			if prev then return prev(...) end
		end
		hooked = true
	else
		pcall(function()
			local se = getSE(); if _G.Hub22_JS_HookInstalled then hooked = true; return end
			if not se or not hookmetamethod or not getnamecallmethod then return end
			local wrap = newcclosure or function(f) return f end
			local old
			old = hookmetamethod(game, "__namecall", wrap(function(self, ...)
				if self == se and getnamecallmethod() == "FireServer" and not (checkcaller and checkcaller()) then
					local first = ...; if first == "equipjutsu" and _G.Hub22_JS_OnEquip then task.defer(_G.Hub22_JS_OnEquip, ...) end
				end
				return old(self, ...)
			end))
			_G.Hub22_JS_HookInstalled = true; hooked = true
		end)
	end
	if not hooked then S.capture = false; log("capture unavailable (no hookmetamethod)") end

	if _G.Hub22_JS_Conn then pcall(function() _G.Hub22_JS_Conn:Disconnect() end) end
	local conn
	conn = U.InputBegan:Connect(function(input, gp)
		if SU then conn:Disconnect(); return end
		if S.listen then
			if input.UserInputType ~= Enum.UserInputType.Keyboard or input.KeyCode == Enum.KeyCode.Unknown then return end
			local set = S.sets[S.listen]
			if set then
				local name = input.KeyCode.Name
				if input.KeyCode == Enum.KeyCode.Escape then set.key = nil; log(set.name .. ": key cleared")
				else set.key = name; log(set.name .. ": key = " .. name) end
			end
			S.listen = nil; task.delay(0.2, function() IB = false end); save(); render(); return
		end
		if gp or not _G.HUB_INJECTED or IB or U:GetFocusedTextBox() then return end
		if input.UserInputType ~= Enum.UserInputType.Keyboard then return end
		local name = input.KeyCode.Name
		for i, set in ipairs(S.sets) do if set.key and set.key == name then equipSet(i); break end end
	end)
	_G.Hub22_JS_Conn = conn
	render(); refreshStatus(); log("loaded | capture hook: " .. (hooked and "LIVE" or "UNAVAILABLE") .. " | " .. #S.sets .. " set(s)")
end)()
-- ===== FIM PARTE 19 =====

-- ============================================================================
-- ===== PARTE 20/22 =====
-- ABA SETTINGS (Keybinds + Save/Load Config de keybinds + Auto Load)
-- ============================================================================
local sColL, sColR = L.CreateColumns(pSet)

L.AddSection(sColL, "Hub Keybinds")
L.AddKeybindRowOnly(sColL, "Menu Key (show / hide)", "BindMenuKey", nil)
L.AddKeybindRowOnly(sColL, "Hotkeys Window Key", "BindHotkeysWindow", function()
	if L.SetHotkeysWindow then L.SetHotkeysWindow(not HC.Visible) end
end)
L.AddKeybindRowOnly(sColL, "Unload Hub Key", "BindUnloadHub", function()
	if _G.VoidHub_KillSwitch then _G.VoidHub_KillSwitch() end
end)

L.AddButton(sColL, "Clear All Keybinds", function()
	local n = 0
	for key in pairs(L.BindsRegistry) do
		if key ~= "BindMenuKey" then MS[key] = "None"; n += 1 end
	end
	for key in pairs(L.BindChips) do pcall(L.RefreshChip, key) end
	for _, f in pairs(L.BindRefreshers) do pcall(f) end
	pcall(L.RefreshHotkeysLayout)
	if _G.SaveSettings then _G.SaveSettings() end
	Notify("Cleared " .. n .. " keybinds (the menu key is kept).", true)
end)

L.AddButton(sColL, "Reset Keybinds To Default", function()
	local n = 0
	for key in pairs(L.BindsRegistry) do
		MS[key] = L.FactoryMy[key]
		MS[key .. "_Hold"] = nil
		n += 1
	end
	if MS.HotkeysVisible then MS.HotkeysVisible = nil end
	for key in pairs(L.BindChips) do pcall(L.RefreshChip, key) end
	for _, f in pairs(L.BindRefreshers) do pcall(f) end
	pcall(L.RefreshHotkeysLayout)
	if _G.SaveSettings then _G.SaveSettings() end
	Notify("Reset " .. n .. " keybinds to their defaults.", true)
end)

L.AddSection(sColL, "All Keybinds")
local summary = L.AddInfoCard(sColL, 34)
local filter = ""
L.AddTextBox(sColL, "Filter", "name...", function(v) filter = tostring(v):lower(); if L.KbRebuild then L.KbRebuild() end end)
local kbList = L.New("Frame", {Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1}, sColL)
L.New("UIListLayout", {Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder}, kbList)

L.KbRebuild = function()
	if not kbList.Parent then return end
	for _, c in ipairs(kbList:GetChildren()) do if c:IsA("GuiObject") then c:Destroy() end end
	local names, used, setCount, conflicts = {}, {}, 0, 0
	for key, data in pairs(L.BindsRegistry) do
		local k = MS[key]
		if k and k ~= "None" then used[k] = (used[k] or 0) + 1; setCount += 1 end
		names[#names + 1] = {key, data}
	end
	for _, n in pairs(used) do if n > 1 then conflicts += n end end
	table.sort(names, function(a, b) return a[2].Name:lower() < b[2].Name:lower() end)
	summary.Text = string.format("%d of %d keybinds set.  %s", setCount, #names, conflicts > 0 and (conflicts .. " share a key.") or "No conflicts.")
	local order = 0
	for _, it in ipairs(names) do
		local key, data = it[1], it[2]
		if filter == "" or data.Name:lower():find(filter, 1, true) then
			order += 1
			local k = MS[key]; local has = k and k ~= "None"
			local row = L.New("Frame", {Size = UDim2.new(1, 0, 0, 36), BackgroundColor3 = C.Card, LayoutOrder = order}, kbList)
			L.Round(row, 10); L.Stroke(row, C.Stroke, 1, 0.5)
			L.New("TextLabel", {Size = UDim2.new(1, -140, 1, 0), Position = UDim2.new(0, 14, 0, 0), BackgroundTransparency = 1, Font = Enum.Font.GothamMedium, TextSize = 13, TextColor3 = C.Text, Text = data.Name, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd}, row)
			local kb = L.New("TextButton", {Size = UDim2.new(0, 86, 0, 24), AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -40, 0.5, 0), BackgroundColor3 = C.Panel, AutoButtonColor = false, Font = Enum.Font.GothamBold, TextSize = 11, Text = L.KeyDisp(k), TextColor3 = (has and (used[k] or 0) > 1) and C.Pink or (has and C.Text or C.Muted)}, row)
			L.Round(kb, 7)
			kb.MouseButton1Click:Connect(function() L.OpenGear(key, data.Name, {noMode = not data.IsToggle}) end)
			if has and key ~= "BindMenuKey" then
				local x = L.New("TextButton", {Size = UDim2.new(0, 24, 0, 24), AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -10, 0.5, 0), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, TextSize = 12, TextColor3 = C.Muted, Text = "x"}, row)
				x.MouseButton1Click:Connect(function()
					MS[key] = "None"; pcall(L.RefreshChip, key); pcall(L.RefreshHotkeysLayout)
					if _G.SaveSettings then _G.SaveSettings() end
					if L.KbRebuild then L.KbRebuild() end
				end)
			end
		end
	end
end
task.defer(function() pcall(L.KbRebuild) end)

-- Config Manager (keybinds)
L.AddSection(sColR, "Config Manager (Keybinds)")
local cfgList = L.AddInfoCard(sColR, 34)
local cfgSelected = nil
local cfgNames = {}
local function refreshCfgList()
	cfgNames = {}
	for name in pairs(CFG_STORE.configs) do table.insert(cfgNames, name) end
	table.sort(cfgNames)
	cfgList.Text = #cfgNames == 0 and "No saved configs yet." or ("Saved: " .. table.concat(cfgNames, ", "))
end
local _, cfgDd = L.AddDropdownList(sColR, "Saved Config", cfgNames, "Select...", function(v) cfgSelected = tostring(v) end)
refreshCfgList()

local nameRowCfg, nameCtlCfg = L.AddTextBox(sColR, "Config Name", "Type name here...", function() end)
local nameBoxCfg = nameRowCfg:FindFirstChildOfClass("TextBox")

local function doSaveCfg()
	local typed = nameBoxCfg and nameBoxCfg.Text or ""
	typed = typed:gsub("^%s+", ""):gsub("%s+$", "")
	if typed == "" then typed = cfgSelected end
	if not typed or typed == "" then Notify("Type a name or select a config.", true); return end
	CFG_STORE.configs[typed] = L.SnapshotBinds()
	cfgSelected = typed
	if nameBoxCfg then nameBoxCfg.Text = "" end
	L.SaveCfgFile(); refreshCfgList()
	Notify("Saved keybind config '" .. typed .. "'.", true)
end
local function doLoadCfg()
	if not cfgSelected or not CFG_STORE.configs[cfgSelected] then Notify("Select a saved config first.", true); return end
	L.ApplyBinds(CFG_STORE.configs[cfgSelected])
	Notify("Loaded keybind config '" .. cfgSelected .. "'.", true)
end
local function doDeleteCfg()
	if not cfgSelected or not CFG_STORE.configs[cfgSelected] then Notify("Select a saved config first.", true); return end
	CFG_STORE.configs[cfgSelected] = nil
	if CFG_STORE.autoLoad == cfgSelected then CFG_STORE.autoLoad = nil end
	cfgSelected = nil; L.SaveCfgFile(); refreshCfgList()
	Notify("Deleted config.", true)
end

L.AddButton(sColR, "Save Config (Keybinds)", doSaveCfg)
L.AddButton(sColR, "Load Config (Keybinds)", doLoadCfg)
L.AddButton(sColR, "Delete Config", doDeleteCfg)

L.AddSection(sColR, "Auto Load")
local autoLbl = L.AddInfoCard(sColR, 34)
local function refreshAutoLbl()
	autoLbl.Text = "Auto Load: " .. (CFG_STORE.autoLoad and ("'" .. CFG_STORE.autoLoad .. "'") or "OFF")
end
refreshAutoLbl()
L.AddToggle(sColR, "Enable Auto Load", CFG_STORE.autoLoad ~= nil, function(v)
	if v then
		if not cfgSelected or not CFG_STORE.configs[cfgSelected] then
			Notify("Select a saved config first (or save one), then turn Auto Load on.", true)
			CFG_STORE.autoLoad = nil; L.SaveCfgFile(); refreshAutoLbl(); return
		end
		CFG_STORE.autoLoad = cfgSelected; L.SaveCfgFile(); refreshAutoLbl()
		Notify("Auto Load ON: '" .. cfgSelected .. "' will load on start.", true)
	else
		CFG_STORE.autoLoad = nil; L.SaveCfgFile(); refreshAutoLbl()
		Notify("Auto Load OFF.", true)
	end
end, nil)

-- Auto load ao iniciar
task.spawn(function()
	if type(CFG_STORE.autoLoad) == "string" and CFG_STORE.configs[CFG_STORE.autoLoad] then
		task.wait(1.2)
		if SU then return end
		L.ApplyBinds(CFG_STORE.configs[CFG_STORE.autoLoad])
		Notify("Auto-loaded keybind config '" .. CFG_STORE.autoLoad .. "'.", true)
	end
end)
-- ===== FIM PARTE 20 =====

-- ============================================================================
-- ===== PARTE 21/22 =====
-- INICIALIZAÇÃO: ToggleHub, bind RightControl, dragging, kill switch, finalização
-- ============================================================================
local HubOpen = true
local isTweeningHub = false
local function ToggleHub()
	if isTweeningHub then return end
	isTweeningHub = true
	HubOpen = not HubOpen
	if HubOpen then
		MC.Visible = true
		local tween = T:Create(MC, TweenInfo.new(0.8, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Position = UDim2.new(0.5, 0, 0.5, 0)})
		tween:Play(); tween.Completed:Wait()
	else
		local tween = T:Create(MC, TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.In), {Position = UDim2.new(0.5, 0, -0.5, 0)})
		tween:Play(); tween.Completed:Wait()
		MC.Visible = false
	end
	isTweeningHub = false
end
L.ToggleHub = ToggleHub

MC.Position = UDim2.new(0.5, 0, -0.5, 0)
MC.Visible = false

task.defer(function()
	_G.HUB_INJECTED = true
	MC.Visible = true
	T:Create(MC, TweenInfo.new(0.8, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Position = UDim2.new(0.5, 0, 0.5, 0)}):Play()
	L.RefreshHotkeysLayout()
end)

U.InputBegan:Connect(function(input, gp)
	if not _G.HUB_INJECTED or SU then return end
	if input.UserInputType == Enum.UserInputType.Keyboard and L.MenuKeyMatch(input) then ToggleHub() end
end)

-- UNLOAD button
UB.MouseButton1Click:Connect(function()
	if _G.VoidHub_KillSwitch then _G.VoidHub_KillSwitch() else SU = true; SG:Destroy() end
end)

-- Kill switch (replica VoidHub_KillSwitch do 22 Hub simplificado)
_G.VoidHub_KillSwitch = function()
	if getgenv then pcall(function() getgenv().SCRIPT_UNLOADED = true end) end
	SU = true
	pcall(function() if _G.Spoof_RenderLoop then _G.Spoof_RenderLoop:Disconnect() end end)
	_G.Spoof_RenderLoop = nil
	pcall(function() if _G.VoidHub_FreecamCleanup then _G.VoidHub_FreecamCleanup() end end)
	pcall(function() if _G.RestoreAllVisualsToNormal then _G.RestoreAllVisualsToNormal() end end)
	_G.FakeSkillImages = {}
	pcall(function()
		local char = LP.Character
		if char and char:FindFirstChild("gunfolder") then
			local bb = game.Lighting:FindFirstChild("blockbreaker")
			if bb then bb.Parent = char.gunfolder end
		end
	end)
	pcall(function()
		local ch = LP.Character
		if ch then
			local hum = ch:FindFirstChild("Humanoid"); local root = ch:FindFirstChild("HumanoidRootPart")
			if hum then hum.WalkSpeed = 16; hum.JumpPower = 50 end
			if root then root.Anchored = false end
			if ch:FindFirstChild("Float") then ch.Float:Destroy() end
		end
	end)
	pcall(function()
		local cg = game:GetService("CoreGui")
		for _, v in ipairs(cg:GetChildren()) do
			if v:IsA("ScreenGui") and (v.Name == "VoidBounty_Gui" or v.Name == "VoidDangerVisual" or v.Name == "StarHub_FovGui" or v.Name == "StarHub_RadarGui") then
				v:Destroy()
			end
		end
	end)
	task.delay(0.05, function() pcall(function() if SG and SG.Parent then SG:Destroy() end end) end)
end

-- Dragging da janela pela TopBar (já implementado na PARTE 2, mas reforçado aqui)
local dragToggle = nil
local dragStart = nil
local startPos = nil
local function updateInput(input)
	local delta = input.Position - dragStart
	local dest = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
	MC.Position = dest
end
TB.InputBegan:Connect(function(input)
	if L.LockWindow then return end
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		dragToggle = true; dragStart = input.Position; startPos = MC.Position
		input.Changed:Connect(function()
			if input.UserInputState == Enum.UserInputState.End then dragToggle = false end
		end)
	end
end)
U.InputChanged:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
		if dragToggle then updateInput(input) end
	end
end)

-- Finalização da barra de abas (switch para Home no início)
L.SwitchTab(tHome, cHome)

-- Search (lupa) -> abre painel de busca
local SP = L.New("Frame", {
	Name = "SearchPanel", Position = CA.Position, Size = CA.Size, BackgroundColor3 = C.Panel,
	Visible = false, ZIndex = 40, ClipsDescendants = true,
}, MC)
L.Round(SP, 12)
local searchBox = L.New("TextBox", {
	Name = "SearchBox", Size = UDim2.new(1, -24, 0, 34), Position = UDim2.new(0, 12, 0, 10),
	BackgroundColor3 = C.Card, Font = Enum.Font.GothamMedium, TextSize = 13, TextColor3 = C.Text,
	PlaceholderText = "Search settings...", PlaceholderColor3 = C.Muted, Text = "", ClearTextOnFocus = false, ZIndex = 41,
}, SP)
L.Round(searchBox, 10)
L.New("UIPadding", {PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10)}, searchBox)
local searchClose = L.New("TextButton", {
	Size = UDim2.new(0, 30, 0, 30), Position = UDim2.new(1, -42, 0, 12), BackgroundTransparency = 1,
	Font = Enum.Font.GothamBold, TextSize = 16, TextColor3 = C.Muted, Text = "X", ZIndex = 42,
}, SP)
local spList = L.New("ScrollingFrame", {
	Position = UDim2.new(0, 0, 0, 54), Size = UDim2.new(1, 0, 1, -54), BackgroundTransparency = 1,
	BorderSizePixel = 0, ScrollBarThickness = 3, ScrollBarImageColor3 = C.Off, CanvasSize = UDim2.new(),
	AutomaticCanvasSize = Enum.AutomaticSize.Y, ZIndex = 41,
}, SP)
L.New("UIListLayout", {Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder}, spList)
L.New("UIPadding", {PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 14), PaddingBottom = UDim.new(0, 12)}, spList)

local function clearSearch() for _, c in ipairs(spList:GetChildren()) do if c:IsA("GuiObject") then c:Destroy() end end end
local function doSearch()
	clearSearch()
	local q = searchBox.Text:lower():gsub("^%s+", ""):gsub("%s+$", "")
	local tokens = {}; for t in q:gmatch("%S+") do tokens[#tokens+1] = t end
	local order = 0
	local function put(e)
		if e.kind == "tab" then return end
		order += 1
		local r = L.New("TextButton", {Size = UDim2.new(1, 0, 0, 42), BackgroundColor3 = C.Card, AutoButtonColor = false, Text = "", LayoutOrder = order, ZIndex = 42}, spList)
		L.Round(r, 10); L.Stroke(r, C.Stroke, 1, 0.5); L.Hover(r, C.Card, C.Purple)
		L.New("TextLabel", {Size = UDim2.new(1, -20, 0, 18), Position = UDim2.new(0, 12, 0, 5), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, TextSize = 13, TextColor3 = C.Text, Text = e.label, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 43}, r)
		L.New("TextLabel", {Size = UDim2.new(1, -20, 0, 14), Position = UDim2.new(0, 12, 0, 23), BackgroundTransparency = 1, Font = Enum.Font.GothamMedium, TextSize = 11, TextColor3 = C.Muted, Text = e.tab .. "  >  " .. e.kind, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 43}, r)
		r.MouseButton1Click:Connect(function()
			SP.Visible = false; searchBox.Text = ""
			for _, tb in ipairs(TC:GetChildren()) do
				if tb:IsA("TextButton") and tb.Name == e.tab then
					local pg = CA:FindFirstChild(e.tab .. "_Page")
					if pg then L.SwitchTab(tb, pg) end
					break
				end
			end
			task.delay(0.3, function()
				if e.row and e.row.Parent then
					local sc = e.row
					while sc and not (sc:IsA("ScrollingFrame") and sc.Name == "ScrollArea") do sc = sc.Parent end
					if sc then
						local s = (L.FitScale and L.FitScale.Scale) or 1
						local y = sc.CanvasPosition.Y + (e.row.AbsolutePosition.Y - sc.AbsolutePosition.Y) / s - 70
						L.Tween(sc, 0.3, {CanvasPosition = Vector2.new(0, math.max(0, y))}, Enum.EasingStyle.Quint)
					end
				end
			end)
		end)
	end
	if #tokens == 0 then
		L.New("TextLabel", {Size = UDim2.new(1, 0, 0, 70), BackgroundTransparency = 1, TextWrapped = true, TextColor3 = C.Muted, TextXAlignment = Enum.TextXAlignment.Center, Text = "Type to search every setting, button and keybind.\nExample: 'fly', 'esp', 'aimlock', 'hide'...", LayoutOrder = 1, ZIndex = 42}, spList)
		return
	end
	local scored = {}
	for _, e in ipairs(L.Entries) do
		if e.kind ~= "tab" then
			local ll = e.label:lower()
			local hay = ll .. " " .. e.tab:lower() .. " " .. e.kind
			local score = 0; local ok = true
			for _, t in ipairs(tokens) do
				if not hay:find(t, 1, true) then ok = false; break end
				score += 1
				local b = ll:find(t, 1, true)
				if b then score += (b == 1) and 4 or 2 end
			end
			if ok then scored[#scored+1] = {e, score} end
		end
	end
	table.sort(scored, function(a, b) if a[2] ~= b[2] then return a[2] > b[2] end; return a[1].label < b[1].label end)
	for i, it in ipairs(scored) do
		if i > 50 then break end
		put(it[1])
	end
	if #scored == 0 then
		L.New("TextLabel", {Size = UDim2.new(1, 0, 0, 60), BackgroundTransparency = 1, TextColor3 = C.Muted, TextXAlignment = Enum.TextXAlignment.Center, Text = "No matches for '" .. q .. "'.", LayoutOrder = 1, ZIndex = 42}, spList)
	end
end
searchBox:GetPropertyChangedSignal("Text"):Connect(doSearch)
searchClose.MouseButton1Click:Connect(function() SP.Visible = false; searchBox.Text = "" end)

SB.MouseButton1Click:Connect(function()
	SP.Visible = not SP.Visible
	if SP.Visible then
		searchBox.Text = ""
		doSearch()
		task.defer(function() searchBox:CaptureFocus() end)
	else
		searchBox:ReleaseFocus()
	end
end)

U.InputBegan:Connect(function(i, gp)
	if SU or not _G.HUB_INJECTED then return end
	if i.UserInputType == Enum.UserInputType.Keyboard and i.KeyCode == Enum.KeyCode.Slash and not gp and not U:GetFocusedTextBox() then
		SP.Visible = true; searchBox.Text = ""; doSearch()
		task.defer(function() searchBox:CaptureFocus() end)
	end
end)

print("[Star Hub] loaded")
-- ===== FIM PARTE 21 =====-- ============================================================================
-- ===== FIM PARTE 22/22 =====
-- FIM DO HUB + LAUNCHER (auto-exec em troca de servidor)
-- ============================================================================
-- STAR HUB SOURCE END (previous line)
]==]
_G.__STARHUB_SOURCE = __STARHUB_SRC

-- ============================================================================
-- AUTO EXECUTE ON SERVER CHANGE / REJOIN
-- Re-executa o hub automaticamente depois de teleporte / server hop / rejoin.
--   1) o launcher no topo entrega o proprio source para o hub (_G.__STARHUB_SOURCE)
--   2) o hub guarda uma copia em "StarHub_AutoExec.lua"
--   3) enfileira um stub via queue_on_teleport
--   4) no novo servidor, o stub carrega aquela copia
--   5) o hub recem-carregado roda este bloco de novo (ciclo continuo)
-- Desligar o hub de proposito pula o proximo auto-execute.
-- ============================================================================
do
	local AE_FILE = "StarHub_AutoExec.lua"
	local AE_SKIP = "StarHub_AutoExec.skip"
	local AE_CFG  = "StarHub_Settings.json"
	local env = (type(getgenv) == "function" and getgenv()) or _G
	local jobId = tostring(game.JobId)

	local canFS = type(writefile) == "function" and type(readfile) == "function" and type(isfile) == "function"

	local function isEnabled()
		-- default LIGADO (AutoExecOnTeleport ~= false)
		local s, d = false, nil
		if canFS and isfile(AE_CFG) then
			s, d = pcall(function() return game:GetService("HttpService"):JSONDecode(readfile(AE_CFG)) end)
		end
		if s and type(d) == "table" and d.AutoExecOnTeleport == false then return false end
		return true
	end

	local STUB_TEMPLATE = [=[
local ok, err = pcall(function()
	local env = (type(getgenv) == "function" and getgenv()) or _G
	local jobId = tostring(game.JobId)
	if env.__STARHUB_AE_JOB == jobId then return end
	env.__STARHUB_AE_JOB = jobId
	if not (type(isfile) == "function" and type(readfile) == "function") then return end
	if isfile(__SKIP__) and readfile(__SKIP__) == "1" then
		if type(writefile) == "function" then pcall(writefile, __SKIP__, "0") end
		return
	end
	if isfile(__CFG__) then
		local s, d = pcall(function()
			return game:GetService("HttpService"):JSONDecode(readfile(__CFG__))
		end)
		if s and type(d) == "table" and d.AutoExecOnTeleport == false then return end
	end
	if not isfile(__FILE__) then return end
	if not game:IsLoaded() then game.Loaded:Wait() end
	task.wait(2)
	if env.__STARHUB_RUNNING == jobId then return end
	local fn, lerr = loadstring(readfile(__FILE__), "=StarHub")
	if not fn then
		warn("[Star Hub] auto-execute: could not load saved hub: " .. tostring(lerr))
		return
	end
	fn()
end)
if not ok then warn("[Star Hub] auto-execute failed: " .. tostring(err)) end
]=]

	local function buildStub()
		local s = STUB_TEMPLATE
		local map = {__SKIP__ = AE_SKIP, __CFG__ = AE_CFG, __FILE__ = AE_FILE}
		for key, value in pairs(map) do
			s = s:gsub(key, function() return '"' .. value .. '"' end)
		end
		return s
	end

	local function getQueueFn()
		if type(queue_on_teleport) == "function" then return queue_on_teleport end
		if type(queueonteleport) == "function" then return queueonteleport end
		if type(syn) == "table" and type(syn.queue_on_teleport) == "function" then return syn.queue_on_teleport end
		if type(fluxus) == "table" and type(fluxus.queue_on_teleport) == "function" then return fluxus.queue_on_teleport end
		return nil
	end

	local function saveCopy()
		if not canFS then return false end
		local src = _G.__STARHUB_SOURCE
		if type(src) ~= "string" or #src < 1000 then
			return isfile(AE_FILE)
		end
		local ok = pcall(function()
			if not (isfile(AE_FILE) and readfile(AE_FILE) == src) then
				writefile(AE_FILE, src)
			end
		end)
		return ok
	end

	local queued = false
	local lastReason = "not armed yet"

	local function queueNow()
		if env.SCRIPT_UNLOADED then lastReason = "hub was unloaded"; return false end
		if not isEnabled() then lastReason = "toggle is OFF"; return false end
		local q = getQueueFn()
		if not q then lastReason = "executor has no queue_on_teleport"; return false end
		if not saveCopy() then lastReason = "could not save the hub copy in workspace"; return false end
		local ok, err = pcall(q, buildStub())
		if ok then
			queued = true; lastReason = "armed"; return true
		end
		lastReason = "queue_on_teleport error: " .. tostring(err)
		return false
	end

	env.__STARHUB_AE_JOB = jobId
	env.__STARHUB_RUNNING = jobId

	pcall(function()
		if canFS and isfile(AE_SKIP) then writefile(AE_SKIP, "0") end
	end)

	-- desligar manualmente = nao re-executa no proximo servidor
	do
		local origKill = _G.VoidHub_KillSwitch
		_G.VoidHub_KillSwitch = function(...)
			pcall(function()
				env.__STARHUB_RUNNING = nil
				if canFS and isEnabled() then writefile(AE_SKIP, "1") end
			end)
			if type(origKill) == "function" then return origKill(...) end
		end
	end

	-- (re)arm antes de todo teleporte
	pcall(function()
		local LP = game:GetService("Players").LocalPlayer
		LP.OnTeleport:Connect(function(state)
			if env.SCRIPT_UNLOADED then return end
			if state == Enum.TeleportState.Failed then queued = false end
			if not queued then queueNow() end
		end)
	end)

	-- arma ja no primeiro teleporte
	if isEnabled() then
		if queueNow() then
			print("[Star Hub] Auto Execute armed")
		else
			warn("[Star Hub] Auto Execute not armed: " .. lastReason)
		end
	end
end

-- Compila e executa o hub embutido COM DETECÇÃO DE ERRO NA TELA
local ok, err = pcall(function()
	local fn, lerr = loadstring(__STARHUB_SRC, "=StarHub")
	if not fn then
		error("ERRO DE COMPILACAO: " .. tostring(lerr))
	end
	fn()
end)

if not ok then
	local pg = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")
	local old = pg:FindFirstChild("StarHub_DEBUG")
	if old then old:Destroy() end
	local sg = Instance.new("ScreenGui")
	sg.Name = "StarHub_DEBUG"
	sg.IgnoreGuiInset = true
	sg.DisplayOrder = 9999
	sg.Parent = pg
	local frame = Instance.new("Frame", sg)
	frame.Size = UDim2.new(0.85, 0, 0.35, 0)
	frame.Position = UDim2.new(0.075, 0, 0.32, 0)
	frame.BackgroundColor3 = Color3.fromRGB(30, 0, 0)
	frame.BackgroundTransparency = 0.1
	Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 10)
	local lbl = Instance.new("TextLabel", frame)
	lbl.Size = UDim2.new(1, -20, 1, -20)
	lbl.Position = UDim2.new(0, 10, 0, 10)
	lbl.BackgroundTransparency = 1
	lbl.TextColor3 = Color3.fromRGB(255, 100, 100)
	lbl.Font = Enum.Font.Code
	lbl.TextSize = 14
	lbl.TextWrapped = true
	lbl.TextXAlignment = Enum.TextXAlignment.Left
	lbl.TextYAlignment = Enum.TextYAlignment.Top
	lbl.Text = "ERRO NO STAR HUB:\n\n" .. tostring(err)
end
