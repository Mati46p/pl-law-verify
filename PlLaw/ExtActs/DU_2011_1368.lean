import PlLaw.Ext

/-! DU/2011/1368: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_1368
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1995/243" => .obowiazujacy
  | "DU/1997/117" => .uchylony
  | "DU/1997/44" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/2000/1156" => .uchylony
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2001/1545" => .obowiazujacy
  | "DU/2001/43" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/1674" => .obowiazujacy
  | "DU/2008/1055" => .obowiazujacy
  | "DU/2013/1635" => .obowiazujacy
  | "DU/2015/1274" => .obowiazujacy
  | "DU/2015/222" => .obowiazujacy
  | "DU/2016/542" => .obowiazujacy
  | "DU/2017/32" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2021/234" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨9, "DU/2021/234"⟩, ⟨24, "DU/2015/222"⟩, ⟨44, "DU/2001/43"⟩, ⟨198, "DU/2017/32"⟩, ⟨264, "DU/1991/131"⟩, ⟨319, "DU/2017/32"⟩, ⟨321, "DU/2017/32"⟩, ⟨323, "DU/2016/542"⟩, ⟨356, "DU/2015/1274"⟩, ⟨383, "DU/1960/168"⟩, ⟨389, "DU/1964/93"⟩, ⟨394, "DU/1997/44"⟩, ⟨401, "DU/2015/1274"⟩, ⟨531, "DU/1964/93"⟩, ⟨532, "DU/1997/44"⟩, ⟨557, "DU/1974/141"⟩, ⟨589, "DU/1960/168"⟩, ⟨597, "DU/2008/1055"⟩, ⟨675, "DU/2001/43"⟩, ⟨679, "DU/2001/43"⟩, ⟨732, "DU/2001/43"⟩, ⟨770, "DU/1960/168"⟩, ⟨771, "DU/1960/168"⟩, ⟨781, "DU/2015/222"⟩, ⟨782, "DU/2001/43"⟩, ⟨786, "DU/2018/1668"⟩, ⟨843, "DU/1974/141"⟩, ⟨844, "DU/1982/214"⟩, ⟨854, "DU/2001/1198"⟩, ⟨896, "DU/1991/131"⟩, ⟨928, "DU/2002/1112"⟩, ⟨947, "DU/1997/602"⟩, ⟨984, "DU/1995/243"⟩, ⟨987, "DU/1995/243"⟩, ⟨1003, "DU/1995/243"⟩, ⟨1018, "DU/1997/44"⟩, ⟨1041, "DU/1995/243"⟩, ⟨1180, "DU/1960/168"⟩, ⟨1181, "DU/1960/168"⟩, ⟨1246, "DU/2021/234"⟩, ⟨1257, "DU/1991/131"⟩, ⟨1265, "DU/2021/234"⟩, ⟨1266, "DU/2021/234"⟩, ⟨1270, "DU/1991/131"⟩, ⟨1277, "DU/2021/234"⟩, ⟨1279, "DU/2021/234"⟩, ⟨1282, "DU/2021/234"⟩, ⟨1287, "DU/2021/234"⟩, ⟨1288, "DU/1995/243"⟩, ⟨1291, "DU/2021/234"⟩, ⟨1328, "DU/2013/1635"⟩, ⟨1349, "DU/1995/243"⟩, ⟨1351, "DU/2001/1545"⟩, ⟨1410, "DU/2002/1674"⟩, ⟨1430, "DU/1991/131"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1110, "DU/1997/117"⟩, ⟨1541, "DU/2000/1156"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_1368
