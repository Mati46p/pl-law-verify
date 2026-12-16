import PlLaw.Ext

/-! DU/2019/1401: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_1401
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2001/44" => .obowiazujacy
  | "DU/2001/811" => .obowiazujacy
  | "DU/2004/287" => .obowiazujacy
  | "DU/2012/1512" => .obowiazujacy
  | "DU/2019/1401" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2020/1298" => .obowiazujacy
  | "DU/2020/1325" => .uchylony
  | "DU/2020/1423" => .obowiazujacy
  | "DU/2020/1493" => .obowiazujacy
  | "DU/2020/2112" => .obowiazujacy
  | "DU/2020/2122" => .obowiazujacy
  | "DU/2020/2123" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2020/256" => .uchylony
  | "DU/2020/285" => .obowiazujacy
  | "DU/2020/695" => .obowiazujacy
  | "DU/2020/944" => .uchylony
  | "DU/2021/117" => .uchylony
  | "DU/2021/129" => .obowiazujacy
  | "DU/2021/187" => .obowiazujacy
  | "DU/2021/306" => .uchylony
  | "DU/2021/54" => .obowiazujacy
  | "DU/2021/630" => .uchylony
  | "DU/2021/72" => .obowiazujacy
  | "DU/2021/97" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2019/1401"⟩, ⟨0, "DU/2020/285"⟩, ⟨0, "DU/2000/718"⟩, ⟨1, "DU/2020/285"⟩, ⟨3, "DU/2001/811"⟩, ⟨19, "DU/2020/1493"⟩, ⟨19, "DU/2020/2112"⟩, ⟨19, "DU/2021/97"⟩, ⟨19, "DU/2001/1381"⟩, ⟨70, "DU/2021/129"⟩, ⟨70, "DU/2012/1512"⟩, ⟨82, "DU/2001/44"⟩, ⟨82, "DU/2004/287"⟩, ⟨110, "DU/2004/287"⟩, ⟨117, "DU/2001/44"⟩, ⟨124, "DU/2020/695"⟩, ⟨124, "DU/2020/1298"⟩, ⟨124, "DU/2020/2320"⟩, ⟨124, "DU/2021/54"⟩, ⟨124, "DU/2021/187"⟩, ⟨124, "DU/2020/1423"⟩, ⟨124, "DU/2020/2122"⟩, ⟨124, "DU/2020/2123"⟩, ⟨124, "DU/2021/72"⟩, ⟨124, "DU/1960/168"⟩, ⟨124, "DU/1997/926"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨3, "DU/2021/117"⟩, ⟨19, "DU/2020/944"⟩, ⟨82, "DU/2021/630"⟩, ⟨82, "DU/2021/306"⟩, ⟨124, "DU/2020/256"⟩, ⟨124, "DU/2020/1325"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_1401
