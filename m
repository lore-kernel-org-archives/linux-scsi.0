Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798774425;
	b=SCnNoIHyomGgX1WFxgCzJyDR5oixF7ADSMNGu8gSznHFm1hIsEYnyDX4Dhe2diNrrt6+
	 dxaaX6x4vIfRSmS+NZoDG3VY1eCZHSagJtymboLuYO1ao607g5DQ2bMPvEtqTrHhYCn2H
	 6KBmeNKaYQJggBgbnVD8Ed70bQMleXJBMfY1l9r9EibGFWEcZ/1ksOWKkAlw5oX1RIk5x
	 d/bwd9Xmmt4dVERd8i5y5uFUWQ+DDCzYT3DSbRBctV9bf4JsyIkAwQo32APP500H9e5C4
	 stKOuQVhj5DkPgSnmcUPcz9+DRYE5hCdwT2SuNP5e5NMehGFfml2jI11pMGiGMVYapA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798774425;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=K+UairBn/fSJJbMPYCBMdvNiSVe1Q44S5U2PV4IHVbQ=;
	b=flBDXzyezGqoxX9CXRDrAq3HsEBqxnrBeFNj3JIxo6Bg9G2DaiSf1CaHZaeI/bSL0SPQ
	 yc18iyzRCQ5x5NgCeB+WlRm19hl9YR8VQez0hT03R+BVEcA5XIg3tV+x4anYMS/oQ8R1q
	 KT5nrCBE/o1LYj4L0/ICtOKYZ6kv4OqCEyhcjwRIUeygQVjO3YPp1nneDBEJlht+rx6g+
	 IuJTcv2k7wNRwcdIhsaFkPLVzsopoK7k70BM62f2l1Q+1oaMsURccsRFH3EbF7f5KOOfA
	 p4NS4o0mDeE4uXFBoqKo1/NrJTtlL+37atgRtIEvoKU15egDyeEzdWkOw7Y+oFq5kXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uz6g5C6l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48F99606A31F
	for <linux-scsi@vger.kernel.org>; Fri,  1 Jan 2027 03:33:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uz6g5C6l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 01BFC1F000CA;
	Fri,  1 Jan 2027 03:33:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798774425;
	bh=K+UairBn/fSJJbMPYCBMdvNiSVe1Q44S5U2PV4IHVbQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Uz6g5C6liK3FjGvXjixpKYIviwoGv2qHT59L+vTKIn6l+A4D8F7blcCygijDbvaQL
	 FOH3TOpZ7ow/pZ/si2YPvn5JXURBkEpJZ7HBDhWy6jNLziKp5xm/D+Hkrxe8McbZCX
	 7DRcc77ptBPj0+TDK4dmZCB9pV+5pHfC5QJ3bQDUTVVrQBSUtLOMH12f90QH4yaZEy
	 9snrUGMlowQ1Jaz6RpNsng+fjlHTvM9b3u+pGzZcga6ARS94vuYwkP30Xvrb9dMU6a
	 rKwMSCbO/VCxZicGWkG1wAh4ii/7F9NaMlYX1djGEJkvw5ap9/PdvLEg/ZQF5EcSWe
	 Sse3u4mIeiv+w==
Message-ID: <sashiko-outbox-294486@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: Out-of-bounds heap read in sd_read_app_tag_own() via a crafted
 MODE SENSE response
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Fisk" <lord.xidious@gmail.com>
Cc: linux-scsi@vger.kernel.org
In-Reply-To: <CAJiLh+039URM+tUXNuVjUVTXr=UmSjjp_6m1D6wmisXTMwai2g@mail.gmail.com>
References: <CAJiLh+039URM+tUXNuVjUVTXr=UmSjjp_6m1D6wmisXTMwai2g@mail.gmail.com>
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
Date: Fri, 01 Jan 2027 03:33:44 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] scsi: sd: missing mandatory Signed-off-by trailer in commit
  message
- [Low] scsi: sd: missing Fixes trailer for commit e0597d70012c
- [Low] scsi: sd: commit message inaccurately claims sibling callers are
  bounded
--

commit 14edac9de803c4be6c39ea8a5607777e8c36da37
Author: David Fisk <lord.xidious@gmail.com>

> Out-of-bounds heap read in sd_read_app_tag_own() via a crafted MODE SENSE=
 response
>
> Hello Martin,
>
> I found an out-of-bounds heap read in sd_read_app_tag_own() and wanted
> to report it, with a fix attached.
>
> This function sends a small MODE SENSE command to the device and then
> looks at a fixed offset inside the response to check a couple of flag
> bits. The offset is computed by adding together two values from the
> response header, one of which is a field the device reports itself and
> which is never checked against either the size of the request or the
> size of the buffer holding the response. A device that reports a large
> value there makes the computed offset point far past the end of the
> allocated buffer, and the two reads at that offset have no bounds
> check at all.
>
> This does not need unusual hardware to trigger. The function only runs
> at all if the device's own earlier responses indicate it supports this
> kind of protection, and a separate check that would otherwise disable
> this on systems whose host controller does not support it runs later
> in the same routine, after this function has already run. Mode-sense
> requests of the kind this function sends are also the default for a
> large class of USB storage devices, not a rare corner case. So a
> misbehaving or malicious storage device can trigger this on its own,
> through its own responses, without anything unusual on the host side.
>
> I did not have the real hardware to test this against, so I pulled the
> relevant header-parsing logic and the function itself out into a small
> standalone program, changed nothing about how they work, and fed it a
> crafted response with a large value in that field. Running that under
> AddressSanitizer gives a clean, reproducible heap-buffer-overflow
> read, and a much larger bad value instead runs far enough out to hit
> unmapped memory and crash outright. A normal, well-formed response
> with that field left at zero parses correctly and does not crash, so
> this isn't a fluke of the test setup. That harness and its output are
> attached.
>
> I also checked the other function in this same file that computes the
> identical offset from the same two fields, sd_read_cache_type(), and
> it already bounds every use of that offset against the actual response
> length before touching the buffer. This function never received the
> same check.

[Severity: Low]
Is this accurate about the other callers in drivers/scsi/sd.c?
cache_type_store() computes the same offset from data.header_length and
data.block_descriptor_length into a 64-byte stack buffer without a bounds
check before reading and modifying buffer_data.  sd_read_io_hints() also
parses a scsi_mode_sense() response using data.header_length + data.length
without clamping to SD_BUF_SIZE.

> The fix is a small patch, attached, that rejects the response and
> returns early if the offset would put either of the two reads past the
> end of what was actually requested, the same way this function already
> rejects a response that is too short in a different way. It applies
> cleanly against the current tree, and I built the file afterward with
> no new warnings, including with the stricter warning level on.
>
> Happy to answer any questions or provide more detail if it would help.
>
> Thank you,
> David Fisk

[Severity: High]
The commit message is missing a Signed-off-by trailer.  Every kernel patch
needs a Signed-off-by: Name <email> line per
Documentation/process/submitting-patches.rst before it can be merged.

[Severity: Low]
This is a bug fix for the unchecked offset calculation introduced with
sd_read_app_tag_own().  Should it include:

  Fixes: e0597d70012c ("[SCSI] sd: Identify DIF protection type and applica=
tion tag ownership")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/CAJiLh+039URM+tUXNu=
VjUVTXr=3DUmSjjp_6m1D6wmisXTMwai2g@mail.gmail.com?part=3D1
