import PlLaw.Ext

/-! DU/2004/625: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2004_625
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1997/369" => .uchylony
  | "DU/1997/926" => .obowiazujacy
  | "DU/1999/752" => .uchylony
  | "DU/2000/718" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2004/287" => .obowiazujacy
  | "DU/2004/625" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2008/634" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/647" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2020/1421" => .uchylony
  | "DU/2020/344" => .uchylony
  | "DU/2022/1570" => .obowiazujacy
  | "DU/2022/1726" => .obowiazujacy
  | "DU/2022/2157" => .uchylony
  | "DU/2022/2185" => .obowiazujacy
  | "DU/2022/2311" => .obowiazujacy
  | "DU/2022/2375" => .obowiazujacy
  | "DU/2022/2651" => .uchylony
  | "DU/2022/2727" => .obowiazujacy
  | "DU/2022/541" => .uchylony
  | "DU/2022/672" => .uchylony
  | "DU/2022/916" => .uchylony
  | "DU/2023/221" => .uchylony
  | "DU/2023/412" => .obowiazujacy
  | "DU/2023/588" => .obowiazujacy
  | "DU/2023/641" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2022/1570"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2004/625"⟩, ⟨1, "DU/2022/1570"⟩, ⟨111, "DU/1960/168"⟩, ⟨208, "DU/2023/641"⟩, ⟨208, "DU/2018/646"⟩, ⟨208, "DU/2018/647"⟩, ⟨419, "DU/1960/168"⟩, ⟨420, "DU/2002/1204"⟩, ⟨447, "DU/2002/1204"⟩, ⟨448, "DU/1960/168"⟩, ⟨483, "DU/1960/168"⟩, ⟨897, "DU/2022/1726"⟩, ⟨897, "DU/2022/2311"⟩, ⟨897, "DU/2023/412"⟩, ⟨897, "DU/1991/444"⟩, ⟨916, "DU/2022/1726"⟩, ⟨916, "DU/2022/2185"⟩, ⟨916, "DU/2022/2375"⟩, ⟨916, "DU/2004/880"⟩, ⟨917, "DU/2004/880"⟩, ⟨1087, "DU/2004/287"⟩, ⟨1280, "DU/2022/2727"⟩, ⟨1280, "DU/2023/412"⟩, ⟨1280, "DU/2023/588"⟩, ⟨1280, "DU/2008/634"⟩, ⟨1569, "DU/1997/926"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/1421"⟩, ⟨208, "DU/2023/221"⟩, ⟨208, "DU/2022/541"⟩, ⟨420, "DU/2020/344"⟩, ⟨897, "DU/2022/672"⟩, ⟨916, "DU/2022/916"⟩, ⟨1280, "DU/2022/2157"⟩, ⟨1569, "DU/2022/2651"⟩, ⟨1584, "DU/1999/752"⟩, ⟨1584, "DU/1997/369"⟩, ⟨1594, "DU/1999/752"⟩, ⟨1594, "DU/1997/369"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2004_625
