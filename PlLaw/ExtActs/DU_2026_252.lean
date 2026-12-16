import PlLaw.Ext

/-! DU/2026/252: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2026_252
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/95" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/576" => .obowiazujacy
  | "DU/1998/578" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2000/1321" => .obowiazujacy
  | "DU/2000/580" => .obowiazujacy
  | "DU/2002/1301" => .obowiazujacy
  | "DU/2004/1800" => .uchylony
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2011/657" => .obowiazujacy
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2018/1000" => .obowiazujacy
  | "DU/2018/1560" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2021/2333" => .obowiazujacy
  | "DU/2023/1703" => .obowiazujacy
  | "DU/2024/1221" => .obowiazujacy
  | "DU/2024/1222" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2018/1560"⟩, ⟨46, "DU/1990/95"⟩, ⟨51, "DU/1991/131"⟩, ⟨51, "DU/2018/1560"⟩, ⟨52, "DU/1991/400"⟩, ⟨55, "DU/1997/769"⟩, ⟨60, "DU/1997/926"⟩, ⟨61, "DU/1998/576"⟩, ⟨67, "DU/1998/578"⟩, ⟨72, "DU/1998/887"⟩, ⟨73, "DU/2000/580"⟩, ⟨74, "DU/2000/1321"⟩, ⟨75, "DU/2002/1301"⟩, ⟨76, "DU/2006/1119"⟩, ⟨79, "DU/2018/1560"⟩, ⟨82, "DU/2018/1560"⟩, ⟨83, "DU/2018/1560"⟩, ⟨85, "DU/2011/657"⟩, ⟨86, "DU/2016/1579"⟩, ⟨90, "DU/2018/1560"⟩, ⟨96, "DU/2018/1000"⟩, ⟨97, "DU/2019/2019"⟩, ⟨105, "DU/2021/2333"⟩, ⟨112, "DU/2023/1703"⟩, ⟨113, "DU/2024/1221"⟩, ⟨114, "DU/2024/1222"⟩, ⟨123, "DU/2005/565"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨142, "DU/2004/1800"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2026_252
