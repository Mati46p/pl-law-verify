import PlLaw.Ext

/-! DU/2001/574: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_574
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1966/151" => .obowiazujacy
  | "DU/1981/122" => .obowiazujacy
  | "DU/1982/19" => .obowiazujacy
  | "DU/1990/191" => .obowiazujacy
  | "DU/1990/253" => .obowiazujacy
  | "DU/1990/541" => .obowiazujacy
  | "DU/1991/151" => .obowiazujacy
  | "DU/1991/161" => .uchylony
  | "DU/1991/217" => .uchylony
  | "DU/1991/329" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1991/464" => .obowiazujacy
  | "DU/1991/80" => .uchylony
  | "DU/1992/20" => .obowiazujacy
  | "DU/1992/78" => .obowiazujacy
  | "DU/1993/127" => .obowiazujacy
  | "DU/1993/180" => .obowiazujacy
  | "DU/1993/82" => .obowiazujacy
  | "DU/1994/285" => .obowiazujacy
  | "DU/1994/3" => .obowiazujacy
  | "DU/1994/368" => .uchylony
  | "DU/1994/547" => .obowiazujacy
  | "DU/1995/2" => .uchylony
  | "DU/1995/426" => .obowiazujacy
  | "DU/1995/474" => .uchylony
  | "DU/1995/791" => .obowiazujacy
  | "DU/1996/102" => .obowiazujacy
  | "DU/1996/189" => .obowiazujacy
  | "DU/1996/405" => .uchylony
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/561" => .obowiazujacy
  | "DU/1996/680" => .obowiazujacy
  | "DU/1996/775" => .obowiazujacy
  | "DU/1997/272" => .obowiazujacy
  | "DU/1997/357" => .uchylony
  | "DU/1997/43" => .obowiazujacy
  | "DU/1997/673" => .obowiazujacy
  | "DU/1997/675" => .uchylony
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/777" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1997/945" => .uchylony
  | "DU/1998/1014" => .uchylony
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/1119" => .uchylony
  | "DU/1998/1126" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/983" => .uchylony
  | "DU/1999/1178" => .uchylony
  | "DU/1999/1255" => .obowiazujacy
  | "DU/1999/360" => .obowiazujacy
  | "DU/1999/485" => .uchylony
  | "DU/1999/778" => .obowiazujacy
  | "DU/2000/1041" => .obowiazujacy
  | "DU/2000/1158" => .obowiazujacy
  | "DU/2000/1193" => .obowiazujacy
  | "DU/2000/1251" => .uchylony
  | "DU/2000/1268" => .obowiazujacy
  | "DU/2000/1315" => .obowiazujacy
  | "DU/2000/1323" => .obowiazujacy
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/239" => .obowiazujacy
  | "DU/2000/291" => .obowiazujacy
  | "DU/2000/306" => .obowiazujacy
  | "DU/2000/383" => .obowiazujacy
  | "DU/2000/550" => .uchylony
  | "DU/2000/69" => .obowiazujacy
  | "DU/2000/703" => .obowiazujacy
  | "DU/2000/948" => .obowiazujacy
  | "DU/2001/18" => .obowiazujacy
  | "DU/2001/459" => .obowiazujacy
  | "DU/2001/497" => .obowiazujacy
  | "DU/2001/499" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨18, "DU/1998/668"⟩, ⟨18, "DU/1998/1118"⟩, ⟨18, "DU/2000/136"⟩, ⟨18, "DU/2000/239"⟩, ⟨18, "DU/2000/291"⟩, ⟨18, "DU/2000/1323"⟩, ⟨18, "DU/1982/19"⟩, ⟨21, "DU/1999/360"⟩, ⟨21, "DU/1999/778"⟩, ⟨21, "DU/1999/1255"⟩, ⟨21, "DU/2000/69"⟩, ⟨21, "DU/2000/136"⟩, ⟨21, "DU/2000/1041"⟩, ⟨21, "DU/2000/1315"⟩, ⟨21, "DU/2001/497"⟩, ⟨22, "DU/2000/1041"⟩, ⟨22, "DU/2000/1158"⟩, ⟨22, "DU/2001/497"⟩, ⟨29, "DU/2000/1041"⟩, ⟨29, "DU/2001/459"⟩, ⟨39, "DU/1992/78"⟩, ⟨39, "DU/1993/127"⟩, ⟨39, "DU/1995/426"⟩, ⟨39, "DU/1996/189"⟩, ⟨39, "DU/1996/680"⟩, ⟨39, "DU/1997/926"⟩, ⟨39, "DU/1997/943"⟩, ⟨39, "DU/1998/1126"⟩, ⟨39, "DU/2000/1193"⟩, ⟨39, "DU/2000/1268"⟩, ⟨39, "DU/2000/1315"⟩, ⟨39, "DU/1966/151"⟩, ⟨43, "DU/1992/102"⟩, ⟨44, "DU/1993/137"⟩, ⟨75, "DU/1990/191"⟩, ⟨75, "DU/1990/253"⟩, ⟨75, "DU/1990/541"⟩, ⟨75, "DU/1991/151"⟩, ⟨75, "DU/1992/20"⟩, ⟨75, "DU/1993/180"⟩, ⟨75, "DU/1994/3"⟩, ⟨75, "DU/1994/285"⟩, ⟨75, "DU/1996/102"⟩, ⟨75, "DU/1996/496"⟩, ⟨75, "DU/1997/43"⟩, ⟨78, "DU/1991/329"⟩, ⟨78, "DU/1991/444"⟩, ⟨78, "DU/1991/464"⟩, ⟨78, "DU/1993/82"⟩, ⟨78, "DU/1993/280"⟩, ⟨78, "DU/1994/3"⟩, ⟨78, "DU/1994/547"⟩, ⟨78, "DU/1995/791"⟩, ⟨78, "DU/1996/496"⟩, ⟨78, "DU/1996/561"⟩, ⟨78, "DU/1996/775"⟩, ⟨78, "DU/1997/272"⟩, ⟨78, "DU/1997/769"⟩, ⟨78, "DU/1997/777"⟩, ⟨78, "DU/2000/306"⟩, ⟨78, "DU/2000/948"⟩, ⟨78, "DU/2001/18"⟩, ⟨78, "DU/1997/184"⟩, ⟨78, "DU/1997/603"⟩, ⟨78, "DU/1997/673"⟩, ⟨78, "DU/1997/770"⟩, ⟨78, "DU/1997/926"⟩, ⟨78, "DU/1998/668"⟩, ⟨78, "DU/1999/400"⟩, ⟨78, "DU/2000/180"⟩, ⟨78, "DU/2000/383"⟩, ⟨78, "DU/2000/703"⟩, ⟨78, "DU/2000/1315"⟩, ⟨78, "DU/1981/122"⟩, ⟨82, "DU/2000/1041"⟩, ⟨82, "DU/2001/459"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨18, "DU/1997/357"⟩, ⟨21, "DU/1998/1014"⟩, ⟨21, "DU/1999/485"⟩, ⟨21, "DU/2000/550"⟩, ⟨21, "DU/2000/1251"⟩, ⟨21, "DU/2001/499"⟩, ⟨22, "DU/2000/550"⟩, ⟨29, "DU/1998/983"⟩, ⟨29, "DU/1998/1119"⟩, ⟨39, "DU/1991/161"⟩, ⟨42, "DU/1991/217"⟩, ⟨78, "DU/1991/80"⟩, ⟨78, "DU/1994/368"⟩, ⟨78, "DU/1995/2"⟩, ⟨78, "DU/1995/474"⟩, ⟨78, "DU/1996/405"⟩, ⟨78, "DU/1997/675"⟩, ⟨78, "DU/1997/945"⟩, ⟨78, "DU/1999/1178"⟩, ⟨82, "DU/1998/983"⟩, ⟨82, "DU/1998/1119"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_574
