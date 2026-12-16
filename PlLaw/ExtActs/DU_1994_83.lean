import PlLaw.Ext

/-! DU/1994/83: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1994_83
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1952/234" => .uchylony
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/59" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1997/539" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2009/1540" => .obowiazujacy
  | "DU/2010/618" => .obowiazujacy
  | "DU/2010/619" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2018/1293" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2019/534" => .obowiazujacy
  | "DU/2021/1641" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2024/1221" => .obowiazujacy
  | "DU/2024/1222" => .obowiazujacy
  | "DU/2024/1254" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨44, "DU/2017/59"⟩, ⟨44, "DU/2022/655"⟩, ⟨44, "DU/1991/425"⟩, ⟨45, "DU/2018/1293"⟩, ⟨57, "DU/2002/1204"⟩, ⟨64, "DU/2024/1221"⟩, ⟨85, "DU/1964/93"⟩, ⟨99, "DU/2018/1668"⟩, ⟨162, "DU/2002/1204"⟩, ⟨176, "DU/2002/1204"⟩, ⟨230, "DU/2018/1668"⟩, ⟨235, "DU/2021/1641"⟩, ⟨238, "DU/2018/1668"⟩, ⟨244, "DU/2010/618"⟩, ⟨244, "DU/2010/619"⟩, ⟨244, "DU/2019/534"⟩, ⟨251, "DU/1997/539"⟩, ⟨309, "DU/2009/1540"⟩, ⟨353, "DU/2010/618"⟩, ⟨412, "DU/2012/1529"⟩, ⟨561, "DU/1964/296"⟩, ⟨656, "DU/1964/59"⟩, ⟨770, "DU/1964/296"⟩, ⟨772, "DU/1964/296"⟩, ⟨773, "DU/1964/296"⟩, ⟨790, "DU/1960/168"⟩, ⟨870, "DU/2024/1254"⟩, ⟨872, "DU/2024/1222"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨864, "DU/1952/234"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1994_83
