import PlLaw.Ext

/-! DU/2008/1055: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2008_1055
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1984/318" => .obowiazujacy
  | "DU/1984/320" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1997/740" => .obowiazujacy
  | "DU/1998/577" => .uchylony
  | "DU/2000/1156" => .uchylony
  | "DU/2001/872" => .uchylony
  | "DU/2003/1502" => .uchylony
  | "DU/2004/1807" => .uchylony
  | "DU/2005/1016" => .obowiazujacy
  | "DU/2005/1221" => .uchylony
  | "DU/2005/1997" => .uchylony
  | "DU/2006/693" => .uchylony
  | "DU/2006/708" => .obowiazujacy
  | "DU/2007/1095" => .uchylony
  | "DU/2007/1238" => .obowiazujacy
  | "DU/2007/590" => .obowiazujacy
  | "DU/2007/732" => .obowiazujacy
  | "DU/2008/1055" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨3, "DU/1984/318"⟩, ⟨3, "DU/1984/319"⟩, ⟨3, "DU/2005/1016"⟩, ⟨3, "DU/1984/320"⟩, ⟨3, "DU/1984/321"⟩, ⟨3, "DU/1986/177"⟩, ⟨4, "DU/2005/1016"⟩, ⟨49, "DU/2006/708"⟩, ⟨49, "DU/2008/1055"⟩, ⟨49, "DU/1997/740"⟩, ⟨250, "DU/2007/590"⟩, ⟨263, "DU/1990/462"⟩, ⟨325, "DU/1997/740"⟩, ⟨331, "DU/1997/740"⟩, ⟨332, "DU/1997/740"⟩, ⟨337, "DU/1997/740"⟩, ⟨339, "DU/1997/740"⟩, ⟨342, "DU/1997/740"⟩, ⟨500, "DU/1991/131"⟩, ⟨508, "DU/2006/708"⟩, ⟨508, "DU/1997/740"⟩, ⟨511, "DU/2007/732"⟩, ⟨511, "DU/2007/1238"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨49, "DU/2005/1221"⟩, ⟨204, "DU/2001/872"⟩, ⟨204, "DU/1998/577"⟩, ⟨217, "DU/1998/577"⟩, ⟨226, "DU/1998/577"⟩, ⟨263, "DU/2005/1997"⟩, ⟨343, "DU/2007/1095"⟩, ⟨343, "DU/2004/1807"⟩, ⟨500, "DU/2003/1502"⟩, ⟨508, "DU/2005/1221"⟩, ⟨511, "DU/2006/693"⟩, ⟨511, "DU/2000/1156"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2008_1055
