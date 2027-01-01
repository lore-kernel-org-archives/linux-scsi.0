Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798778020;
	b=Lnc7zeLGlzijcmtkZ/wix1DnEbJ/2gOXJnJqTbsgNp0hlNOeGsisaj5B+OPRfj3b9jtQ
	 M3Ejm7/Q0sFDzOhJCCAVqRGgnqFEVua6gRh8ImRLK7YqA07AcRPgP4UZjQwRA8aEDq1mS
	 Vw3/0ZfPvCAesonDzxgbQth/iZNzd5Eycfabg39do23giktZJ3D8cdFEQHg5GnTw28ORH
	 2SBnqf2Tp/fQ2U/dGaDOGX9ohXX+2dwrort/5EOfg9U+zSRbicJiXSFnQcgu7rtuuLYCw
	 anXASz+Nyid2AcGi7VyRGD7DDAZTFdMO5owCxGM+cNAHCEcY+fh2sP/DSR++WF6R7cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798778020;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7+9dDXW0YW98jLdmdnT0HeOjNOWbzvG5uqSSDepHgxE=;
	b=2NJ5B5s88iSZOiBIdZBijkTiGcDbxDc1oWJv0OGRvH5ZY4PFjLn82I/vU4qhjAe6a8on
	 l5dScodFNtTU05yNqlD+j7dzd2015YsdThG/6+5XCfB58ayN9XLFe/3BXSNedExnUD3F1
	 KT4L5LjRC9SpsjNXci744tKZ4SA3DqRJJC5wMJggaDOttzMFEPR1jwO8JIdpTSesyalez
	 2fvMAF0xpozvA4h6Re6Tfg+qz3BVYJo7Kj/F6MVxJ391h6cs3yYRSzV78PHQpuzY5fU5h
	 +uVqVIxnNxLMJnz42jbOK5GWA7Xy/zCROz/YuqxGTvqHA8xTd23X9xDsbdk2lYtH5Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WfJnWGKu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E43D606A31F
	for <linux-scsi@vger.kernel.org>; Fri,  1 Jan 2027 04:33:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WfJnWGKu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9FCE51F000C4;
	Fri,  1 Jan 2027 04:33:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798778019;
	bh=7+9dDXW0YW98jLdmdnT0HeOjNOWbzvG5uqSSDepHgxE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WfJnWGKuRlhE/m7cMMcgQBW50wtIij2BTmeiZgPcrNNWZw9Bn6gZsvczS4KSgq+6r
	 a/XDsiuKsChkGwRp079QrwRDfMeofhD+c4w68LsRBMyXb99QEQf1Ey5W92hQIyEqIe
	 N1xv8VXkek6OB7Mk0ffQh7AkrhFfyObORefActgN7UZMxcDtWdk/14z6X4Jqk+Ybwz
	 vzgR5PrdowEflyBawtARdkpb7c8K6ADRtyyBO195BGP0ivqxKKN1YVtjrDHUY6PvZL
	 zhwlIP+EOmE4kBOgutMgFzKtqnTRMHCdzdRdH/Mow9rN+HDKO/oo6Pk6b9ns+RqfDR
	 BPKDcw1BbuazQ==
Message-ID: <sashiko-outbox-294500@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: Repeated out-of-bounds heap read in sd_read_io_hints() via a
 crafted MODE SENSE response
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Fisk" <lord.xidious@gmail.com>
Cc: linux-scsi@vger.kernel.org
In-Reply-To: <CAJiLh+0x=+HA9PDL07HV16t3bViyy2yC1GCvPi9N+Myp8+02_g@mail.gmail.com>
References: <CAJiLh+0x=+HA9PDL07HV16t3bViyy2yC1GCvPi9N+Myp8+02_g@mail.gmail.com>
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
Date: Fri, 01 Jan 2027 04:33:39 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] scsi: sd: sd_read_io_hints() rejects valid responses instead
  of clamping
- [Low] scsi: sd: factual errors and pasted email cover letter in commit
  message
--

commit 17c83dde88d6bfdcf12f8ae64ee13b19bf40c57b
Author: David Fisk <lord.xidious@gmail.com>

> Repeated out-of-bounds heap read in sd_read_io_hints() via a crafted MODE=
 SENSE response
>
> Hello Martin,
>
> I found a repeated out-of-bounds heap read in sd_read_io_hints() and
> wanted to report it, with a fix attached.
>
> This function sends a MODE SENSE command into the shared per-disk
> buffer used during revalidation, then computes a starting point and an
> ending point to scan a list of descriptors between them. The starting
> point is always safely inside the buffer, since it's based on a fixed
> offset. The ending point, though, is computed by adding together two
> values from the response header, one of which is a field the device
> reports itself and which is never checked against the size of the
> buffer. A device that reports a large enough value there pushes the
> ending point far past the end of the buffer, sometimes tens of
> thousands of bytes past it.
>
> The scan loop then walks from the starting point toward that ending
> point, reading one byte of each descriptor along the way to decide
> whether to keep going. Once it walks past the real buffer, it keeps
> reading out-of-bounds memory on every step of the loop, not just once,
> until it happens to hit a value that stops the loop or the read
> finally faults.
>
> This function runs automatically during normal disk probing for SCSI,
> SATA, and USB mass-storage disks. The only thing that skips it is a
> short list of two specific device vendor and model strings that are
> known to behave badly with this mode page; any other device, including
> an ordinary or emulated one that simply returns a crafted response,
> reaches the vulnerable code with no action needed from whoever is
> using the machine.
>
> I did not have the real hardware to test this against, so I pulled the
> relevant header-parsing logic and the function's own scan loop out
> into a small standalone program, changed nothing about how either
> works, and fed it a crafted response with a large value in that field,
> with the simulated device also reporting every descriptor slot as
> enabled so the loop has a reason to keep going instead of stopping on
> its first step. Running that under AddressSanitizer gives a clean,
> reproducible stack-buffer-overflow read at the exact point the real
> code's scan would be reading out of bounds. A normal, well-formed
> response with that field left small parses correctly and does not
> crash, so this isn't a fluke of the test setup. That harness and its
> output are attached.
>
> I also checked the other function in this same file that computes a
> similar offset from a similar response field, sd_read_cache_type(),
> and it clamps that value against the size of the buffer before using
> it. This function never received the same check.
>
> The fix is a small patch, attached, that rejects the response and
> returns early if the header length plus the reported mode data length
> would exceed the buffer, before the starting and ending points are
> computed. It applies cleanly against the current tree, and I built the
> file afterward with no new warnings.
>
> Happy to answer any questions or provide more detail if it would help.
>
> Thank you,
> David Fisk
>
> sd_read_io_hints() issues a MODE SENSE(10) into the shared 512-byte
> (SD_BUF_SIZE) buffer and then computes
>
>         start =3D (void *)buffer + data.header_length + 16;
>         end =3D (void *)buffer + ALIGN_DOWN(data.header_length + data.len=
gth,
>                                           sizeof(*end));
>
> before scanning descriptors from start to end. data.header_length is
> the fixed value 8, but data.length is a 16-bit field taken directly
> from the device's response with no validation against the buffer
> size, so it can be as large as 65537. A device that reports a large
> mode data length makes "end" point far past the 512-byte buffer, and
> the scan loop
>
>         for (desc =3D start; desc < end; desc++)
>                 if (!desc->st_enble || !sd_is_perm_stream(sdkp, desc - st=
art))
>                         break;
>
> dereferences desc->st_enble at every step from start toward end, so it
> keeps reading out of bounds, not just once, until it happens to hit a
> zero bit or faults.
>
> Sibling code in the same file (sd_read_cache_type()) clamps its
> equivalent device-reported length against SD_BUF_SIZE before using it;
> sd_read_io_hints() never got that check.
>
> Fix by rejecting the response if header_length plus length would
> exceed the buffer, before start/end are computed.
>
> Fixes: 4f53138fffc2b18396859aa4ff3e7ef2b0839c2b ("scsi: sd: Translate dat=
a lifetime information")
> Signed-off-by: David Fisk <lord.xidious@gmail.com>

[Severity: Low]
Could the commit message be cleaned up before applying?  It currently
embeds an email cover letter referencing attachments that are not part
of the commit, pasted above a duplicated commit description.

It also states that sd_read_io_hints() runs on USB mass-storage disks
and is only skipped for two vendor/model entries, whereas sdev_init()
in drivers/usb/storage/scsiglue.c and uas_sdev_init() in
drivers/usb/storage/uas.c unconditionally set BLIST_SKIP_IO_HINTS.

Finally, data.header_length is hardcoded to 8 in scsi_mode_sense()
rather than read from the response header, and is already included in
data.length.

> diff --git a/drivers/scsi/sd.c b/drivers/scsi/sd.c
> index 8a709c64d974d..8167dd35e02f6 100644
> --- a/drivers/scsi/sd.c
> +++ b/drivers/scsi/sd.c
> @@ -3398,6 +3398,8 @@ static void sd_read_io_hints(struct scsi_disk *sdkp=
, unsigned char *buffer)
>  			      sdkp->max_retries, &data, &sshdr);
>  	if (res < 0)
>  		return;
> +	if (data.header_length + data.length > SD_BUF_SIZE)
> +		return;
>  	start =3D (void *)buffer + data.header_length + 16;
>  	end =3D (void *)buffer + ALIGN_DOWN(data.header_length + data.length,
>  					  sizeof(*end));

[Severity: Medium]
Does this check reject valid MODE SENSE(10) responses and silently
disable constrained-stream write hints?

scsi_mode_sense() sets data.length to the full available mode parameter
length, which already includes the 8-byte data.header_length.  Adding
data.header_length + data.length double-counts the header and rejects
valid 505..512-byte responses that fit inside SD_BUF_SIZE.

A compliant SBC-5 disk with more than 30 group descriptors also
reports data.length > SD_BUF_SIZE while truncating the transfer to
512 bytes.  Returning early leaves sdkp->permanent_stream_count at 0
(or stale on revalidation), disabling write lifetime hints.

Clamping the end bound to min_t(size_t, data.length, SD_BUF_SIZE), as
sd_read_cache_type() does, avoids out-of-bounds reads while still
parsing the permanent streams in the received prefix.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/CAJiLh+0x=3D+HA9PDL=
07HV16t3bViyy2yC1GCvPi9N+Myp8+02_g@mail.gmail.com?part=3D1
