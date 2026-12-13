import PlLaw.Ext

/-! DU/2022/1855: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_1855
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1996/55" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/1997/777" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2005/1485" => .obowiazujacy
  | "DU/2010/523" => .obowiazujacy
  | "DU/2010/530" => .obowiazujacy
  | "DU/2020/2050" => .uchylony
  | "DU/2021/1064" => .uchylony
  | "DU/2021/1236" => .obowiazujacy
  | "DU/2021/1285" => .uchylony
  | "DU/2021/1491" => .obowiazujacy
  | "DU/2021/1728" => .obowiazujacy
  | "DU/2021/179" => .uchylony
  | "DU/2021/1805" => .uchylony
  | "DU/2021/1882" => .uchylony
  | "DU/2021/2052" => .obowiazujacy
  | "DU/2021/2054" => .obowiazujacy
  | "DU/2021/2057" => .uchylony
  | "DU/2021/2448" => .obowiazujacy
  | "DU/2021/2469" => .obowiazujacy
  | "DU/2021/276" => .uchylony
  | "DU/2021/472" => .obowiazujacy
  | "DU/2021/53" => .uchylony
  | "DU/2021/735" => .uchylony
  | "DU/2022/1061" => .uchylony
  | "DU/2022/1115" => .obowiazujacy
  | "DU/2022/1138" => .uchylony
  | "DU/2022/1301" => .obowiazujacy
  | "DU/2022/1375" => .uchylony
  | "DU/2022/1700" => .obowiazujacy
  | "DU/2022/1726" => .obowiazujacy
  | "DU/2022/1812" => .obowiazujacy
  | "DU/2022/22" => .obowiazujacy
  | "DU/2022/329" => .uchylony
  | "DU/2022/655" => .obowiazujacy
  | "DU/2022/764" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2021/472"⟩, ⟨0, "DU/2021/1236"⟩, ⟨0, "DU/2021/2054"⟩, ⟨0, "DU/2022/22"⟩, ⟨0, "DU/2022/655"⟩, ⟨0, "DU/1997/557"⟩, ⟨211, "DU/2021/1491"⟩, ⟨211, "DU/2021/2052"⟩, ⟨211, "DU/2022/1301"⟩, ⟨211, "DU/1960/168"⟩, ⟨212, "DU/1964/296"⟩, ⟨213, "DU/1990/179"⟩, ⟨214, "DU/2022/1115"⟩, ⟨214, "DU/1990/462"⟩, ⟨217, "DU/1996/55"⟩, ⟨220, "DU/2022/1726"⟩, ⟨220, "DU/1997/553"⟩, ⟨228, "DU/1997/555"⟩, ⟨238, "DU/1997/777"⟩, ⟨241, "DU/2022/655"⟩, ⟨241, "DU/2022/1457"⟩, ⟨241, "DU/2002/1270"⟩, ⟨242, "DU/2004/2135"⟩, ⟨243, "DU/2021/2469"⟩, ⟨243, "DU/2022/763"⟩, ⟨243, "DU/2022/764"⟩, ⟨243, "DU/2022/1700"⟩, ⟨243, "DU/2022/1812"⟩, ⟨243, "DU/2005/1485"⟩, ⟨244, "DU/2021/1728"⟩, ⟨244, "DU/2021/2448"⟩, ⟨244, "DU/2022/655"⟩, ⟨244, "DU/2022/1115"⟩, ⟨244, "DU/2010/523"⟩, ⟨247, "DU/2010/530"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/53"⟩, ⟨211, "DU/2021/735"⟩, ⟨212, "DU/2021/1805"⟩, ⟨213, "DU/2021/1882"⟩, ⟨214, "DU/2022/1061"⟩, ⟨217, "DU/2021/276"⟩, ⟨220, "DU/2022/1138"⟩, ⟨228, "DU/2022/1375"⟩, ⟨238, "DU/2021/179"⟩, ⟨241, "DU/2022/329"⟩, ⟨242, "DU/2021/1285"⟩, ⟨243, "DU/2020/2050"⟩, ⟨244, "DU/2021/1064"⟩, ⟨247, "DU/2021/2057"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_1855
