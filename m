Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548028;
	b=Zh8tiB89M6XAXaZM678ASEEx8y5Tu4E8QWWabIBnjRYuST+x3bszjz2eeI7OL3ERmhMp
	 jQCvCsIjCfz/G+CB9Ai6Az+Y/a2CBVDtr535hacBoKjrqzzCCxdJnhZWHcffVZG8TBrwn
	 3EX+z89p0QLYLJgIIlSy2VJkOuCjqg5ixmdYuhkjNfI4KTyKG+cxoRNfda8wFDBkupqVO
	 DJHBA0wSe1LsTYtBrrtjRZ040BUHvOYf5Kn/rGUqzMqhSFgEIpDF6qwgNaBocQpNaUkX2
	 TLrx0D74eEG3fY/7gZgETDbsyZL5NEpTZT0piMtWdReFffXL+/acV+ok1aVlEx2MoHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548028;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BF52//JhwBCT7/RrgwY9xylN1+wX7wf1bdVjgsaqBxA=;
	b=eCEL6JSkt87pHDPBeoG72oto0c62/L7sZfeGjIa9+FR74FOsjLjyVVCPu9SU0cOvWn7F
	 ECpxtDlTmx08db8hBTmVzhYkMSFIiDf22yBwmRgyHvxJeNCO9ibiTwRWaVYsbq90gQRJK
	 KtoTeubtaaMffyMuIA3dkg8lVN/jwCERXT4K3fiD8mUPEt98Y8X5paaVPYT8RB0Zrx35F
	 glq+ufTEvMQ7Biiux/fkNjjCpZy4IH4QBqzLg38woA81HyHZzGxkhydQLUxext+Pj6EuG
	 +25sCQcCDQwr4dDn/aDQ//VRowIOzhb0VyOB3q9DYT+OHKRkHw93zNeeaSgBQU6quMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JyBAavXN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFA9E606A31F
	for <linux-scsi@vger.kernel.org>; Tue, 29 Dec 2026 12:40:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JyBAavXN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 609A61F000D9;
	Tue, 29 Dec 2026 12:40:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798548027;
	bh=BF52//JhwBCT7/RrgwY9xylN1+wX7wf1bdVjgsaqBxA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JyBAavXNejuNWKwTwTZEYC2UMZP7pdcJutPuZhB9zMnvG4IgEAQAPy/jKWkBQ0q5Q
	 qJ0zUeAPRtIJ8fNrs2B6Tzlt4oHbQ2u18HTCpvW6m5Qtq3UiXt3RCdGGJNnDv8BmcQ
	 3qfHWD3gM3/Q+BSPznayXvVWX6MN86KUQaPHN5wRWmoOVwVeiQienzwbhfgUJIm4Ea
	 Lb5El/GGXXdQ3f2oZw/piUn3Ab686g67oI07cgLyAWi6KvoKhyr8xurAxMYkISCMSG
	 umXJa87vE4APtFGE1jWN+UlU+sleTIiAHdfLHuUre5gyK4IVZq785hroR4YK2kYkYf
	 wvqww8p6aQx5w==
Message-ID: <sashiko-outbox-291524@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] scsi: leapraid: Add __must_hold() annotations
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dongdong Hao" <doubled@leap-io-kernel.com>
Cc: linux-scsi@vger.kernel.org
In-Reply-To: <20261229123006.340282-1-doubled@leap-io-kernel.com>
References: <20261229123006.340282-1-doubled@leap-io-kernel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 12:40:26 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] scsi: leapraid: Makefile omits CONTEXT_ANALYSIS :=3D y
- [Low] scsi: leapraid: __must_hold() missing on .c definitions
--

commit 69773ae719fbff529384fb93cb018ce6e4fb90c2
Author: Dongdong Hao <doubled@leap-io-kernel.com>

scsi: leapraid: Add __must_hold() annotations

This commit adds __must_hold() annotations to five lock-requiring
function declarations in drivers/scsi/leapraid/leapraid_func.h so Clang
context analysis can check callers at compile time.

Link: https://lore.kernel.org/r/cfb0c1ee-bbb8-222b-d8b9-e691f8540e14@inria.=
fr/
Link: https://lore.kernel.org/r/ffed0ee8-d11c-c315-24d6-2d0087f12512@inria.=
fr/

> Verified with Clang 23.1.9 and CONFIG_WARN_CONTEXT_ANALYSIS=3Dy
> that the driver builds without warnings and that removing the
> required locking triggers the expected diagnostics.

[Severity: Low]
Does drivers/scsi/leapraid/Makefile also need CONTEXT_ANALYSIS :=3D y?

In scripts/Makefile.lib, CONFIG_WARN_CONTEXT_ANALYSIS=3Dy only passes
CFLAGS_CONTEXT_ANALYSIS when CONTEXT_ANALYSIS is set for the directory or
object (or CONFIG_WARN_CONTEXT_ANALYSIS_ALL=3Dy, which defaults to n).
The setting in drivers/scsi/Makefile does not propagate to subdirectories.

Without CONTEXT_ANALYSIS :=3D y in drivers/scsi/leapraid/Makefile,
__must_hold() expands to nothing under CONFIG_WARN_CONTEXT_ANALYSIS=3Dy and
Clang performs no compile-time lock checking on leapraid.

> diff --git a/drivers/scsi/leapraid/leapraid_func.h b/drivers/scsi/leaprai=
d/leapraid_func.h
> index a16390a71662a..413588f33b5c4 100644
> --- a/drivers/scsi/leapraid/leapraid_func.h
> +++ b/drivers/scsi/leapraid/leapraid_func.h
> @@ -1351,7 +1351,8 @@ int leapraid_issue_locked_tm(struct leapraid_adapte=
r *adapter, u16 handle,
>  			     u16 taskid_task, u8 tr_method);
>  int leapraid_issue_tm(struct leapraid_adapter *adapter, u16 handle,
>  		      uint channel, uint id, uint lun, u8 type,
> -		      u16 taskid_task, u8 tr_method);
> +		      u16 taskid_task, u8 tr_method)
> +	__must_hold(&adapter->driver_cmds.tm_cmd.mutex);

[Severity: Low]
Should the __must_hold() annotations also be added to the function
definitions in leapraid_os.c and leapraid_func.c?

scripts/coccinelle/locks/must_hold.cocci runs with --no-includes and only
inspects the .c file itself, so it does not see annotations placed solely
on prototypes in leapraid_func.h.

Because leapraid_issue_tm() in drivers/scsi/leapraid/leapraid_os.c and the
four leapraid_hold_lock_get_sas_dev_*() definitions in leapraid_func.c
remain unannotated, must_hold.cocci and the kernel test robot reports
cited in the Closes trailers will continue to fire.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229123006.3402=
82-1-doubled@leap-io-kernel.com?part=3D1
