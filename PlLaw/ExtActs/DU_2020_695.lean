import PlLaw.Ext

/-! DU/2020/695: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2020_695
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1982/19" => .obowiazujacy
  | "DU/1982/230" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2004/177" => .uchylony
  | "DU/2005/114" => .obowiazujacy
  | "DU/2007/1280" => .obowiazujacy
  | "DU/2007/849" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2009/1540" => .obowiazujacy
  | "DU/2010/523" => .obowiazujacy
  | "DU/2010/618" => .obowiazujacy
  | "DU/2010/619" => .obowiazujacy
  | "DU/2010/675" => .obowiazujacy
  | "DU/2011/112" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2017/1051" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/1669" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/1495" => .obowiazujacy
  | "DU/2019/1572" => .obowiazujacy
  | "DU/2019/534" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | "DU/2020/568" => .obowiazujacy
  | "DU/2024/1221" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/2018/646"⟩, ⟨8, "DU/2020/374"⟩, ⟨9, "DU/2000/1037"⟩, ⟨11, "DU/2008/1570"⟩, ⟨23, "DU/2000/1037"⟩, ⟨25, "DU/2002/1204"⟩, ⟨38, "DU/1997/926"⟩, ⟨66, "DU/1994/591"⟩, ⟨138, "DU/1997/553"⟩, ⟨138, "DU/2005/114"⟩, ⟨138, "DU/2019/1572"⟩, ⟨139, "DU/2000/1037"⟩, ⟨140, "DU/2019/1495"⟩, ⟨140, "DU/2019/1572"⟩, ⟨142, "DU/2016/2259"⟩, ⟨144, "DU/2000/1037"⟩, ⟨144, "DU/2019/1572"⟩, ⟨148, "DU/2010/619"⟩, ⟨149, "DU/2010/618"⟩, ⟨150, "DU/2018/1669"⟩, ⟨151, "DU/2018/1668"⟩, ⟨152, "DU/2019/534"⟩, ⟨153, "DU/2018/1668"⟩, ⟨154, "DU/2018/1668"⟩, ⟨155, "DU/2018/1668"⟩, ⟨156, "DU/2018/1668"⟩, ⟨157, "DU/2018/1668"⟩, ⟨158, "DU/2018/1668"⟩, ⟨159, "DU/2018/1668"⟩, ⟨160, "DU/2018/1668"⟩, ⟨161, "DU/2018/1668"⟩, ⟨162, "DU/2018/1668"⟩, ⟨165, "DU/2018/1668"⟩, ⟨166, "DU/2018/1668"⟩, ⟨170, "DU/2018/1668"⟩, ⟨172, "DU/2018/1668"⟩, ⟨173, "DU/2018/1668"⟩, ⟨175, "DU/2018/1668"⟩, ⟨176, "DU/2018/1668"⟩, ⟨177, "DU/2018/1668"⟩, ⟨178, "DU/2018/1668"⟩, ⟨179, "DU/2018/1668"⟩, ⟨181, "DU/2010/675"⟩, ⟨182, "DU/2024/1221"⟩, ⟨184, "DU/2010/675"⟩, ⟨187, "DU/1997/602"⟩, ⟨215, "DU/2009/1540"⟩, ⟨215, "DU/1982/230"⟩, ⟨216, "DU/2010/618"⟩, ⟨217, "DU/2017/1051"⟩, ⟨220, "DU/2009/1540"⟩, ⟨222, "DU/2007/849"⟩, ⟨223, "DU/1964/296"⟩, ⟨225, "DU/2010/523"⟩, ⟨226, "DU/2010/523"⟩, ⟨228, "DU/2007/1280"⟩, ⟨229, "DU/2007/1280"⟩, ⟨231, "DU/2008/1505"⟩, ⟨235, "DU/1982/19"⟩, ⟨236, "DU/1982/19"⟩, ⟨238, "DU/2012/1529"⟩, ⟨241, "DU/2012/1529"⟩, ⟨243, "DU/2009/1540"⟩, ⟨244, "DU/1997/926"⟩, ⟨251, "DU/2012/1529"⟩, ⟨252, "DU/2008/1570"⟩, ⟨253, "DU/2018/1668"⟩, ⟨254, "DU/2011/112"⟩, ⟨270, "DU/2020/568"⟩, ⟨293, "DU/1998/887"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨27, "DU/2004/177"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_695
