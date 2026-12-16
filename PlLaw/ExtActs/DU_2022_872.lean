import PlLaw.Ext

/-! DU/2022/872: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_872
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/147" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1996/703" => .obowiazujacy
  | "DU/1997/938" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1997/940" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2000/1252" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2003/594" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2007/1379" => .obowiazujacy
  | "DU/2015/238" => .obowiazujacy
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2016/2261" => .obowiazujacy
  | "DU/2016/68" => .obowiazujacy
  | "DU/2016/996" => .obowiazujacy
  | "DU/2017/819" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/940"⟩, ⟨2, "DU/2003/535"⟩, ⟨10, "DU/2003/535"⟩, ⟨47, "DU/1997/939"⟩, ⟨49, "DU/1982/147"⟩, ⟨50, "DU/1991/350"⟩, ⟨51, "DU/1992/86"⟩, ⟨52, "DU/1997/939"⟩, ⟨58, "DU/1997/939"⟩, ⟨59, "DU/1997/939"⟩, ⟨63, "DU/1997/940"⟩, ⟨69, "DU/1997/940"⟩, ⟨70, "DU/2000/1252"⟩, ⟨77, "DU/2003/535"⟩, ⟨84, "DU/2003/594"⟩, ⟨84, "DU/1997/940"⟩, ⟨85, "DU/2004/1546"⟩, ⟨88, "DU/2005/1538"⟩, ⟨89, "DU/2005/1539"⟩, ⟨158, "DU/2006/1119"⟩, ⟨159, "DU/1997/938"⟩, ⟨159, "DU/1997/940"⟩, ⟨159, "DU/2000/1252"⟩, ⟨163, "DU/1998/1118"⟩, ⟨165, "DU/2007/1379"⟩, ⟨172, "DU/2015/238"⟩, ⟨175, "DU/2016/68"⟩, ⟨176, "DU/2016/996"⟩, ⟨238, "DU/1982/147"⟩, ⟨238, "DU/1996/703"⟩, ⟨266, "DU/2016/2261"⟩, ⟨267, "DU/2016/2259"⟩, ⟨270, "DU/2017/819"⟩, ⟨271, "DU/2019/2019"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_872
