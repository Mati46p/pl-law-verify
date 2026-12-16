import PlLaw.Ext

/-! DU/2013/628: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2013_628
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/124" => .obowiazujacy
  | "DU/1982/230" => .obowiazujacy
  | "DU/1990/461" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1994/535" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/724" => .obowiazujacy
  | "DU/1997/740" => .obowiazujacy
  | "DU/1999/549" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2006/708" => .obowiazujacy
  | "DU/2006/709" => .obowiazujacy
  | "DU/2007/590" => .obowiazujacy
  | "DU/2008/1055" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2009/504" => .obowiazujacy
  | "DU/2010/523" => .obowiazujacy
  | "DU/2014/24" => .obowiazujacy
  | "DU/2016/904" => .obowiazujacy
  | "DU/2018/138" => .obowiazujacy
  | "DU/2018/729" => .obowiazujacy
  | "DU/2022/1700" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2025/820" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨27, "DU/1997/740"⟩, ⟨31, "DU/2009/504"⟩, ⟨34, "DU/2022/655"⟩, ⟨35, "DU/1982/230"⟩, ⟨36, "DU/1990/462"⟩, ⟨36, "DU/1990/461"⟩, ⟨37, "DU/1994/535"⟩, ⟨38, "DU/1997/724"⟩, ⟨39, "DU/2002/1112"⟩, ⟨40, "DU/2008/1055"⟩, ⟨41, "DU/2008/1570"⟩, ⟨42, "DU/2014/24"⟩, ⟨44, "DU/1999/549"⟩, ⟨45, "DU/1999/549"⟩, ⟨67, "DU/2018/138"⟩, ⟨67, "DU/1997/740"⟩, ⟨68, "DU/2018/729"⟩, ⟨69, "DU/2007/590"⟩, ⟨90, "DU/1982/124"⟩, ⟨109, "DU/1990/461"⟩, ⟨117, "DU/2002/1112"⟩, ⟨166, "DU/1997/553"⟩, ⟨220, "DU/1999/549"⟩, ⟨254, "DU/1997/602"⟩, ⟨268, "DU/2002/1112"⟩, ⟨314, "DU/2010/523"⟩, ⟨355, "DU/2022/1700"⟩, ⟨402, "DU/2002/676"⟩, ⟨403, "DU/2006/708"⟩, ⟨404, "DU/2006/709"⟩, ⟨418, "DU/2002/1112"⟩, ⟨429, "DU/2016/904"⟩, ⟨450, "DU/1997/740"⟩, ⟨489, "DU/2025/820"⟩, ⟨490, "DU/2003/789"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2013_628
