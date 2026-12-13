import PlLaw.Ext

/-! DU/2003/721: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2003_721
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1990/191" => .obowiazujacy
  | "DU/1990/253" => .obowiazujacy
  | "DU/1990/541" => .obowiazujacy
  | "DU/1991/151" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1991/464" => .obowiazujacy
  | "DU/1992/20" => .obowiazujacy
  | "DU/1993/180" => .obowiazujacy
  | "DU/1994/285" => .obowiazujacy
  | "DU/1994/3" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1996/102" => .obowiazujacy
  | "DU/1996/496" => .obowiazujacy
  | "DU/1997/43" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2000/1099" => .obowiazujacy
  | "DU/2000/1126" => .uchylony
  | "DU/2000/1157" => .uchylony
  | "DU/2000/1268" => .obowiazujacy
  | "DU/2000/543" => .uchylony
  | "DU/2000/679" => .uchylony
  | "DU/2000/838" => .uchylony
  | "DU/2000/958" => .obowiazujacy
  | "DU/2000/959" => .obowiazujacy
  | "DU/2001/1085" => .obowiazujacy
  | "DU/2001/1189" => .obowiazujacy
  | "DU/2001/1192" => .uchylony
  | "DU/2001/1229" => .uchylony
  | "DU/2001/1323" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2001/1447" => .obowiazujacy
  | "DU/2001/1623" => .obowiazujacy
  | "DU/2001/1793" => .obowiazujacy
  | "DU/2001/1800" => .obowiazujacy
  | "DU/2001/42" => .obowiazujacy
  | "DU/2001/603" => .uchylony
  | "DU/2001/627" => .obowiazujacy
  | "DU/2002/1070" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/1271" => .obowiazujacy
  | "DU/2002/1287" => .obowiazujacy
  | "DU/2002/1672" => .uchylony
  | "DU/2002/1682" => .obowiazujacy
  | "DU/2002/1816" => .obowiazujacy
  | "DU/2002/1826" => .uchylony
  | "DU/2002/1957" => .obowiazujacy
  | "DU/2002/2058" => .obowiazujacy
  | "DU/2002/253" => .obowiazujacy
  | "DU/2002/365" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2002/804" => .obowiazujacy
  | "DU/2002/984" => .uchylony
  | "DU/2003/15" => .obowiazujacy
  | "DU/2003/392" => .obowiazujacy
  | "DU/2003/408" => .obowiazujacy
  | "DU/2003/592" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2003/718" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/2000/958"⟩, ⟨2, "DU/2001/1371"⟩, ⟨2, "DU/2002/253"⟩, ⟨2, "DU/2002/365"⟩, ⟨2, "DU/2002/554"⟩, ⟨2, "DU/2002/676"⟩, ⟨2, "DU/2002/804"⟩, ⟨2, "DU/2002/1816"⟩, ⟨2, "DU/2003/717"⟩, ⟨2, "DU/1985/60"⟩, ⟨11, "DU/1960/168"⟩, ⟨50, "DU/2001/627"⟩, ⟨50, "DU/2002/676"⟩, ⟨50, "DU/2002/1271"⟩, ⟨50, "DU/2002/1957"⟩, ⟨50, "DU/2003/392"⟩, ⟨50, "DU/2003/717"⟩, ⟨62, "DU/1990/191"⟩, ⟨62, "DU/1990/253"⟩, ⟨62, "DU/1990/541"⟩, ⟨62, "DU/1991/151"⟩, ⟨62, "DU/1992/20"⟩, ⟨62, "DU/1993/180"⟩, ⟨62, "DU/1994/3"⟩, ⟨62, "DU/1994/285"⟩, ⟨62, "DU/1996/102"⟩, ⟨62, "DU/1996/496"⟩, ⟨62, "DU/1997/43"⟩, ⟨62, "DU/2002/1271"⟩, ⟨67, "DU/2001/1447"⟩, ⟨67, "DU/2001/1800"⟩, ⟨67, "DU/2002/253"⟩, ⟨67, "DU/2002/676"⟩, ⟨67, "DU/2002/1070"⟩, ⟨67, "DU/2002/1112"⟩, ⟨67, "DU/2002/1271"⟩, ⟨67, "DU/2002/1682"⟩, ⟨67, "DU/2002/2058"⟩, ⟨67, "DU/2003/15"⟩, ⟨67, "DU/2003/717"⟩, ⟨67, "DU/1997/741"⟩, ⟨75, "DU/2000/1268"⟩, ⟨75, "DU/2001/42"⟩, ⟨75, "DU/2001/1085"⟩, ⟨75, "DU/2001/1190"⟩, ⟨75, "DU/2001/1439"⟩, ⟨75, "DU/2001/1800"⟩, ⟨75, "DU/2002/676"⟩, ⟨75, "DU/2003/718"⟩, ⟨75, "DU/1994/414"⟩, ⟨120, "DU/1960/168"⟩, ⟨129, "DU/1960/168"⟩, ⟨130, "DU/1960/168"⟩, ⟨138, "DU/2000/958"⟩, ⟨138, "DU/2001/1371"⟩, ⟨138, "DU/2002/253"⟩, ⟨138, "DU/2002/365"⟩, ⟨138, "DU/2002/554"⟩, ⟨138, "DU/2002/676"⟩, ⟨138, "DU/2002/804"⟩, ⟨138, "DU/2002/1816"⟩, ⟨138, "DU/2003/717"⟩, ⟨138, "DU/1985/60"⟩, ⟨139, "DU/2000/958"⟩, ⟨139, "DU/2000/1268"⟩, ⟨139, "DU/2001/1189"⟩, ⟨139, "DU/2001/1623"⟩, ⟨139, "DU/2002/253"⟩, ⟨139, "DU/2002/1682"⟩, ⟨139, "DU/2003/717"⟩, ⟨139, "DU/1991/444"⟩, ⟨140, "DU/2001/1323"⟩, ⟨140, "DU/2001/1793"⟩, ⟨140, "DU/2002/253"⟩, ⟨140, "DU/2002/676"⟩, ⟨140, "DU/2002/1287"⟩, ⟨140, "DU/2003/64"⟩, ⟨140, "DU/2003/408"⟩, ⟨140, "DU/2003/592"⟩, ⟨140, "DU/1991/464"⟩, ⟨141, "DU/2002/253"⟩, ⟨141, "DU/1994/627"⟩, ⟨145, "DU/2001/1447"⟩, ⟨145, "DU/2001/1800"⟩, ⟨145, "DU/2002/253"⟩, ⟨145, "DU/2002/676"⟩, ⟨145, "DU/2002/1070"⟩, ⟨145, "DU/2002/1112"⟩, ⟨145, "DU/2002/1271"⟩, ⟨145, "DU/2002/1682"⟩, ⟨145, "DU/2002/2058"⟩, ⟨145, "DU/2003/15"⟩, ⟨145, "DU/2003/717"⟩, ⟨145, "DU/1997/741"⟩, ⟨149, "DU/2000/959"⟩, ⟨149, "DU/2000/1099"⟩, ⟨149, "DU/2001/1085"⟩, ⟨149, "DU/2002/1031"⟩, ⟨150, "DU/2001/627"⟩, ⟨150, "DU/2002/676"⟩, ⟨150, "DU/2002/1271"⟩, ⟨150, "DU/2002/1957"⟩, ⟨150, "DU/2003/392"⟩, ⟨150, "DU/2003/717"⟩, ⟨173, "DU/1994/627"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨2, "DU/2000/838"⟩, ⟨2, "DU/2002/984"⟩, ⟨2, "DU/2002/1826"⟩, ⟨50, "DU/2001/1229"⟩, ⟨50, "DU/2002/984"⟩, ⟨67, "DU/2000/543"⟩, ⟨67, "DU/2002/984"⟩, ⟨75, "DU/2000/1126"⟩, ⟨75, "DU/2000/1157"⟩, ⟨75, "DU/2001/1229"⟩, ⟨138, "DU/2000/838"⟩, ⟨138, "DU/2002/984"⟩, ⟨138, "DU/2002/1826"⟩, ⟨139, "DU/2000/679"⟩, ⟨139, "DU/2002/984"⟩, ⟨140, "DU/2001/603"⟩, ⟨140, "DU/2001/1229"⟩, ⟨141, "DU/2001/1192"⟩, ⟨145, "DU/2000/543"⟩, ⟨145, "DU/2002/984"⟩, ⟨149, "DU/2002/1672"⟩, ⟨150, "DU/2001/1229"⟩, ⟨150, "DU/2002/984"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_721
