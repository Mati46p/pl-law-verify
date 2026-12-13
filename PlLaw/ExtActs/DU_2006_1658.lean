import PlLaw.Ext

/-! DU/2006/1658: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2006_1658
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1982/80" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1991/493" => .obowiazujacy
  | "DU/1996/405" => .uchylony
  | "DU/1998/576" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2000/1071" => .uchylony
  | "DU/2000/1158" => .obowiazujacy
  | "DU/2001/1080" => .uchylony
  | "DU/2001/1229" => .uchylony
  | "DU/2001/123" => .uchylony
  | "DU/2001/1590" => .uchylony
  | "DU/2001/627" => .obowiazujacy
  | "DU/2002/1177" => .uchylony
  | "DU/2002/363" => .uchylony
  | "DU/2003/1537" => .uchylony
  | "DU/2003/1749" => .uchylony
  | "DU/2003/789" => .obowiazujacy
  | "DU/2004/1206" => .obowiazujacy
  | "DU/2004/1291" => .obowiazujacy
  | "DU/2004/1711" => .uchylony
  | "DU/2004/177" => .uchylony
  | "DU/2004/1808" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/2390" => .uchylony
  | "DU/2004/2572" => .uchylony
  | "DU/2004/2701" => .uchylony
  | "DU/2004/2703" => .obowiazujacy
  | "DU/2005/1365" => .uchylony
  | "DU/2005/1484" => .uchylony
  | "DU/2005/2019" => .uchylony
  | "DU/2005/2104" => .uchylony
  | "DU/2005/2255" => .uchylony
  | "DU/2005/435" => .uchylony
  | "DU/2005/727" => .obowiazujacy
  | "DU/2006/1163" => .uchylony
  | "DU/2006/1199" => .obowiazujacy
  | "DU/2006/1217" => .uchylony
  | "DU/2006/472" => .uchylony
  | "DU/2006/902" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨40, "DU/2004/2703"⟩, ⟨40, "DU/2005/727"⟩, ⟨71, "DU/1998/576"⟩, ⟨84, "DU/2006/1199"⟩, ⟨84, "DU/2001/627"⟩, ⟨344, "DU/1960/168"⟩, ⟨346, "DU/2004/1206"⟩, ⟨346, "DU/1982/80"⟩, ⟨347, "DU/1991/425"⟩, ⟨348, "DU/1991/444"⟩, ⟨349, "DU/1991/493"⟩, ⟨351, "DU/1998/576"⟩, ⟨361, "DU/1998/887"⟩, ⟨362, "DU/2000/1158"⟩, ⟨366, "DU/2003/789"⟩, ⟨368, "DU/2004/2135"⟩, ⟨382, "DU/2004/1291"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨40, "DU/2001/1080"⟩, ⟨40, "DU/2004/2390"⟩, ⟨40, "DU/2005/1484"⟩, ⟨71, "DU/2001/1590"⟩, ⟨84, "DU/2006/902"⟩, ⟨84, "DU/2006/1217"⟩, ⟨243, "DU/2006/1163"⟩, ⟨243, "DU/2006/1217"⟩, ⟨243, "DU/2004/177"⟩, ⟨344, "DU/2000/1071"⟩, ⟨346, "DU/2003/1749"⟩, ⟨347, "DU/2004/2572"⟩, ⟨348, "DU/2005/435"⟩, ⟨349, "DU/2001/123"⟩, ⟨350, "DU/2004/1711"⟩, ⟨350, "DU/1996/405"⟩, ⟨351, "DU/2001/1590"⟩, ⟨365, "DU/2005/2019"⟩, ⟨365, "DU/2005/2255"⟩, ⟨365, "DU/2006/1217"⟩, ⟨365, "DU/2001/1229"⟩, ⟨367, "DU/2006/1163"⟩, ⟨367, "DU/2006/1217"⟩, ⟨367, "DU/2004/177"⟩, ⟨369, "DU/2005/1365"⟩, ⟨382, "DU/2002/363"⟩, ⟨382, "DU/2002/1177"⟩, ⟨382, "DU/2003/1537"⟩, ⟨382, "DU/2004/1808"⟩, ⟨382, "DU/2004/2701"⟩, ⟨382, "DU/2005/1484"⟩, ⟨382, "DU/2005/2104"⟩, ⟨382, "DU/2006/472"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2006_1658
