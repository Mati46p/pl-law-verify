import PlLaw.Ext

/-! DU/2010/620: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2010_620
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1984/268" => .obowiazujacy
  | "DU/1985/170" => .uchylony
  | "DU/1990/179" => .obowiazujacy
  | "DU/1991/31" => .obowiazujacy
  | "DU/1991/408" => .uchylony
  | "DU/1991/444" => .obowiazujacy
  | "DU/1991/464" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1996/777" => .obowiazujacy
  | "DU/1997/469" => .uchylony
  | "DU/1997/681" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/2000/1158" => .obowiazujacy
  | "DU/2000/306" => .obowiazujacy
  | "DU/2000/654" => .uchylony
  | "DU/2001/1229" => .uchylony
  | "DU/2001/1403" => .uchylony
  | "DU/2002/1682" => .obowiazujacy
  | "DU/2003/1175" => .uchylony
  | "DU/2003/595" => .uchylony
  | "DU/2004/2390" => .uchylony
  | "DU/2005/1365" => .uchylony
  | "DU/2005/2019" => .uchylony
  | "DU/2005/435" => .uchylony
  | "DU/2006/1217" => .uchylony
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2006/1694" => .uchylony
  | "DU/2006/969" => .uchylony
  | "DU/2007/1186" => .uchylony
  | "DU/2007/1242" => .obowiazujacy
  | "DU/2007/1700" => .uchylony
  | "DU/2007/275" => .uchylony
  | "DU/2007/277" => .uchylony
  | "DU/2007/425" => .uchylony
  | "DU/2007/789" => .uchylony
  | "DU/2007/89" => .uchylony
  | "DU/2008/1049" => .uchylony
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2008/730" => .obowiazujacy
  | "DU/2008/732" => .obowiazujacy
  | "DU/2008/993" => .uchylony
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/1241" => .obowiazujacy
  | "DU/2009/1323" => .uchylony
  | "DU/2009/1706" => .obowiazujacy
  | "DU/2009/417" => .obowiazujacy
  | "DU/2009/641" => .obowiazujacy
  | "DU/2010/146" => .obowiazujacy
  | "DU/2010/473" => .obowiazujacy
  | "DU/2010/613" => .uchylony
  | "DU/2010/615" => .uchylony
  | "DU/2010/616" => .obowiazujacy
  | "DU/2010/617" => .obowiazujacy
  | "DU/2010/618" => .obowiazujacy
  | "DU/2010/619" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/2010/616"⟩, ⟨3, "DU/2010/617"⟩, ⟨4, "DU/2010/618"⟩, ⟨5, "DU/2010/619"⟩, ⟨9, "DU/2009/1241"⟩, ⟨13, "DU/1984/268"⟩, ⟨16, "DU/2010/619"⟩, ⟨18, "DU/1990/179"⟩, ⟨19, "DU/1991/31"⟩, ⟨22, "DU/2010/619"⟩, ⟨29, "DU/1991/444"⟩, ⟨32, "DU/1991/464"⟩, ⟨35, "DU/1992/86"⟩, ⟨38, "DU/1996/777"⟩, ⟨38, "DU/2008/1505"⟩, ⟨39, "DU/1997/769"⟩, ⟨43, "DU/1997/681"⟩, ⟨44, "DU/2000/306"⟩, ⟨45, "DU/2008/730"⟩, ⟨45, "DU/2008/732"⟩, ⟨45, "DU/2008/1505"⟩, ⟨45, "DU/2000/1158"⟩, ⟨49, "DU/2002/1682"⟩, ⟨65, "DU/2006/1592"⟩, ⟨67, "DU/2009/1241"⟩, ⟨68, "DU/2007/1242"⟩, ⟨70, "DU/2008/730"⟩, ⟨70, "DU/2010/473"⟩, ⟨80, "DU/2009/417"⟩, ⟨80, "DU/2009/641"⟩, ⟨81, "DU/2009/1240"⟩, ⟨81, "DU/2010/146"⟩, ⟨82, "DU/2009/1241"⟩, ⟨82, "DU/2009/1706"⟩, ⟨106, "DU/2010/616"⟩, ⟨107, "DU/2010/616"⟩, ⟨109, "DU/2010/616"⟩, ⟨112, "DU/2010/616"⟩, ⟨113, "DU/2010/616"⟩, ⟨113, "DU/1974/141"⟩, ⟨114, "DU/2010/616"⟩, ⟨116, "DU/2010/616"⟩, ⟨117, "DU/2010/616"⟩, ⟨118, "DU/2010/616"⟩, ⟨119, "DU/2010/616"⟩, ⟨122, "DU/2010/617"⟩, ⟨123, "DU/2010/617"⟩, ⟨126, "DU/2010/617"⟩, ⟨127, "DU/2010/617"⟩, ⟨131, "DU/2010/617"⟩, ⟨132, "DU/2010/617"⟩, ⟨133, "DU/2010/617"⟩, ⟨134, "DU/2010/617"⟩, ⟨136, "DU/2010/617"⟩, ⟨140, "DU/2010/618"⟩, ⟨141, "DU/2010/618"⟩, ⟨142, "DU/2010/618"⟩, ⟨145, "DU/2010/618"⟩, ⟨147, "DU/2010/618"⟩, ⟨148, "DU/2010/618"⟩, ⟨150, "DU/2010/618"⟩, ⟨152, "DU/2010/618"⟩, ⟨153, "DU/2010/618"⟩, ⟨154, "DU/2010/618"⟩, ⟨155, "DU/2010/618"⟩, ⟨156, "DU/2010/618"⟩, ⟨157, "DU/2010/618"⟩, ⟨158, "DU/2010/618"⟩, ⟨159, "DU/2010/618"⟩, ⟨162, "DU/2008/730"⟩, ⟨164, "DU/2010/618"⟩, ⟨170, "DU/2010/619"⟩, ⟨180, "DU/2010/619"⟩, ⟨181, "DU/2010/619"⟩, ⟨183, "DU/2010/619"⟩, ⟨184, "DU/2010/619"⟩, ⟨187, "DU/2010/619"⟩, ⟨188, "DU/2010/619"⟩, ⟨189, "DU/2010/619"⟩, ⟨195, "DU/2010/619"⟩, ⟨196, "DU/2010/619"⟩, ⟨199, "DU/2010/619"⟩, ⟨201, "DU/2010/619"⟩, ⟨203, "DU/2010/619"⟩, ⟨204, "DU/2010/619"⟩, ⟨208, "DU/2010/619"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1, "DU/2010/615"⟩, ⟨8, "DU/2008/1049"⟩, ⟨8, "DU/2004/2390"⟩, ⟨9, "DU/2007/789"⟩, ⟨10, "DU/2008/993"⟩, ⟨10, "DU/2009/1323"⟩, ⟨10, "DU/1985/170"⟩, ⟨11, "DU/1997/469"⟩, ⟨13, "DU/2006/969"⟩, ⟨18, "DU/2007/277"⟩, ⟨19, "DU/2010/613"⟩, ⟨24, "DU/2007/89"⟩, ⟨24, "DU/1991/408"⟩, ⟨29, "DU/2005/435"⟩, ⟨32, "DU/2007/1700"⟩, ⟨35, "DU/2000/654"⟩, ⟨38, "DU/2001/1403"⟩, ⟨38, "DU/2006/1217"⟩, ⟨39, "DU/2007/1186"⟩, ⟨45, "DU/2007/275"⟩, ⟨46, "DU/2005/2019"⟩, ⟨46, "DU/2001/1229"⟩, ⟨52, "DU/2003/595"⟩, ⟨52, "DU/2005/1365"⟩, ⟨55, "DU/2006/1694"⟩, ⟨55, "DU/2003/1175"⟩, ⟨60, "DU/2005/1365"⟩, ⟨65, "DU/2007/425"⟩, ⟨67, "DU/2007/789"⟩, ⟨85, "DU/2004/2390"⟩, ⟨85, "DU/2010/615"⟩, ⟨86, "DU/2010/615"⟩, ⟨90, "DU/2010/615"⟩, ⟨91, "DU/2010/615"⟩, ⟨93, "DU/2010/615"⟩, ⟨94, "DU/2004/2390"⟩, ⟨94, "DU/2010/615"⟩, ⟨96, "DU/2010/615"⟩, ⟨97, "DU/2010/615"⟩, ⟨98, "DU/2010/615"⟩, ⟨99, "DU/2010/615"⟩, ⟨100, "DU/2010/615"⟩, ⟨102, "DU/2010/615"⟩, ⟨127, "DU/2004/2390"⟩, ⟨140, "DU/1985/170"⟩, ⟨141, "DU/2004/2390"⟩, ⟨142, "DU/2004/2390"⟩, ⟨143, "DU/1985/170"⟩, ⟨147, "DU/2004/2390"⟩, ⟨148, "DU/2004/2390"⟩, ⟨149, "DU/2004/2390"⟩, ⟨166, "DU/1997/469"⟩, ⟨186, "DU/1997/469"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2010_620
