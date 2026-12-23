import PlLaw.Ext

/-! DU/1985/49: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1985_49
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1984/24" => .obowiazujacy
  | "DU/1993/34" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/679" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/747" => .obowiazujacy
  | "DU/2001/811" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2005/1485" => .obowiazujacy
  | "DU/2006/1225" => .obowiazujacy
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2011/322" => .obowiazujacy
  | "DU/2015/1926" => .obowiazujacy
  | "DU/2016/542" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2017/2111" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/2227" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨19, "DU/2001/747"⟩, ⟨24, "DU/2018/2227"⟩, ⟨28, "DU/2011/322"⟩, ⟨31, "DU/2005/1485"⟩, ⟨32, "DU/2005/1485"⟩, ⟨34, "DU/2017/2111"⟩, ⟨37, "DU/2005/1485"⟩, ⟨38, "DU/2001/811"⟩, ⟨42, "DU/1997/348"⟩, ⟨54, "DU/2008/1570"⟩, ⟨82, "DU/2006/1592"⟩, ⟨107, "DU/1964/93"⟩, ⟨125, "DU/2002/1112"⟩, ⟨134, "DU/1960/168"⟩, ⟨145, "DU/1993/34"⟩, ⟨146, "DU/1984/24"⟩, ⟨155, "DU/2006/1225"⟩, ⟨183, "DU/1974/141"⟩, ⟨185, "DU/1960/168"⟩, ⟨190, "DU/1960/168"⟩, ⟨214, "DU/2006/1592"⟩, ⟨216, "DU/1997/679"⟩, ⟨227, "DU/2018/646"⟩, ⟨271, "DU/2022/655"⟩, ⟨274, "DU/2022/655"⟩, ⟨288, "DU/1960/168"⟩, ⟨338, "DU/2011/322"⟩, ⟨362, "DU/2011/322"⟩, ⟨362, "DU/1966/151"⟩, ⟨370, "DU/2018/646"⟩, ⟨392, "DU/2001/811"⟩, ⟨404, "DU/1998/887"⟩, ⟨406, "DU/1960/168"⟩, ⟨407, "DU/2018/646"⟩, ⟨414, "DU/2001/747"⟩, ⟨415, "DU/2017/1566"⟩, ⟨449, "DU/1960/168"⟩, ⟨505, "DU/2002/1204"⟩, ⟨538, "DU/2017/1566"⟩, ⟨561, "DU/2016/542"⟩, ⟨563, "DU/2016/542"⟩, ⟨564, "DU/2016/542"⟩, ⟨566, "DU/2016/542"⟩, ⟨568, "DU/2016/542"⟩, ⟨587, "DU/2015/1926"⟩, ⟨603, "DU/2015/1926"⟩, ⟨608, "DU/1998/1118"⟩, ⟨621, "DU/1998/1118"⟩, ⟨632, "DU/1960/168"⟩, ⟨635, "DU/2015/1926"⟩, ⟨646, "DU/2018/1668"⟩, ⟨715, "DU/1997/741"⟩, ⟨716, "DU/1997/741"⟩, ⟨764, "DU/1997/741"⟩, ⟨767, "DU/1997/741"⟩, ⟨776, "DU/2001/1148"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1985_49
