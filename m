Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798777636;
	b=4f6rc7wT6H2Nty6ULsUiEv0zJJ2OVMZAFAPnTtQ99DUggwLaXzsg9/3mKBK9kgaqayGP
	 Gu2R4eaJbHu6lq4y7ocMp7dBsYKREg4ax+uRIN72O6t07H5W5tYcN6Mk22yzZLk5MB34z
	 ul+tLwHwTFaEA2JG2wp5QkNSn9La2TslQ3ZL6RMSt2iPccC80mO0BFY2c8bcKYzC0/A3n
	 Yzrud3CRlBJtpHA06rKpaBzayR9cMiAmHWU8aYWc7pGawqsZWGdFDrCIhnzIOv+CWfOks
	 YaK0tppDi+o8B5S3a0rltDZSEJNN3lz14lCNNeRzru9u9UXY+1Nn6p48KsbKy9KdERw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798777636;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fQF4DlLCiQWD+yge7AoEhv8Y78eS5wMuvYfVff6Rdlo=;
	b=rkFQaI5u0Tn+Kn3UfGHzcZfGB/o9m93vocXKvIUmE2tZy9aRvR+KFKiFmT3XDI71RCTt
	 1dERu9wo/0fMskY+GMgBvbHdQcjFo9DkdSmg8ncA6rMuSoJlKb6R8E0ELbGzXZQuS5R5w
	 6cTpCSVngFG8l5YMyblIeTec6rWLhgEVzvoTlVImhW6wzoApDpTSBSsFwnTrYl1pl18J7
	 zDLCZGjTOAbY97qYPsl978DdlyH5O2xZi8QBS6Bo5dlJ9wCVlAhP07fy546gJa8Gu0+iL
	 6vSmuTGS25n9uA8PxvSAj7LWgqI0eJNGWmVyTayBCyeyExCkXU4LGBYBF5GXWgVlI8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W7XQj3tF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8398606A31F
	for <linux-scsi@vger.kernel.org>; Fri,  1 Jan 2027 04:27:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W7XQj3tF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6387E1F000CA;
	Fri,  1 Jan 2027 04:27:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798777636;
	bh=fQF4DlLCiQWD+yge7AoEhv8Y78eS5wMuvYfVff6Rdlo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=W7XQj3tFLHQhP3Tq7qTVkAnbw1WDb2bUWety9RYugLS35usJI2gqCGFnVFoOuStjc
	 /1AV+w6ZZUTKVqQabf31Hxrtd0gNA/9ISHBHwxie4VqACz917HmtokDuQng7YYAr8G
	 /OuS7Qixqstv1Ovyy/LFoj+XDQVcniKhJcIQ4zc+dRTpHCHzplEdPb37AVQpciOoGM
	 mIzAhYOdJR3c9qUISIPoIDJBHpZEFkZaXzPeYFdBD5vf01THfxxcQYE/U+o1hkXYrO
	 +dZm0VxhIn+Pk8dJR0NNDRilAKN3xAN8cLo9KM7SFQNPGeFX8DOqQoAdLLvIhlt4Jc
	 QTNgyYzk87BNg==
Message-ID: <sashiko-outbox-294498@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: Out-of-bounds stack write in cache_type_store() via a crafted
 MODE SENSE response
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Fisk" <lord.xidious@gmail.com>
Cc: linux-scsi@vger.kernel.org
In-Reply-To: <CAJiLh+2vnTBMm-rfOGLqbPKFU3khe1zahDUdRP_ErfcbqqMw6A@mail.gmail.com>
References: <CAJiLh+2vnTBMm-rfOGLqbPKFU3khe1zahDUdRP_ErfcbqqMw6A@mail.gmail.com>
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
Date: Fri, 01 Jan 2027 04:27:16 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] scsi: sd: incomplete MODE SENSE bounds check in
  cache_type_store()
- [Low] scsi: sd: commit message inaccuracies and pasted email cover
  letter
--

commit 7ec10673249c19b69b2fd2be21005d28a1375f0d
Author: David Fisk <lord.xidious@gmail.com>

> Out-of-bounds stack write in cache_type_store() via a crafted MODE SENSE =
response
>
> Hello Martin,
>
> I found an out-of-bounds stack write in cache_type_store(), the sysfs
> handler that lets you read and set a disk's cache_type attribute, and
> wanted to report it, with a fix attached.
>
> This function keeps a small, fixed-size buffer on the stack and sends
> a MODE SENSE command to the device to read the current caching page
> before modifying and writing it back. It then computes an offset into
> that stack buffer by adding together two values from the response
> header, one of which is a field the device reports itself and which is
> never checked against the size of the buffer. A device that reports a
> large enough value there makes the computed offset land outside the
> stack buffer, and the two writes that modify flag bits at that offset
> have no bounds check at all, so they write outside the buffer's
> bounds.
>
> There is a length calculation a few lines above those writes that
> looks like it might be protecting this, but it only bounds a value
> used later for the command that writes the modified page back to the
> device. It does not touch the offset used for the writes themselves,
> so it offers no protection here.
>
> This does not need unusual hardware to trigger, just a device that
> returns a non-conformant or malicious response to an ordinary MODE
> SENSE request when the cache_type attribute is written, which is
> something any process with permission to write that sysfs attribute
> does routinely, for example through hdparm or sdparm.
>
> I did not have the real hardware to test this against, so I pulled the
> relevant header-parsing logic and the function's own logic out into a
> small standalone program, changed nothing about how either works, and
> fed it a crafted response with a large value in that field. Running
> that under AddressSanitizer gives a clean, reproducible
> stack-buffer-overflow, both a read and a write, at the exact offset
> the real code computes. A normal, well-formed response with that field
> left small parses correctly and does not crash, so this isn't a fluke
> of the test setup. That harness and its output are attached.
>
> The fix is a small patch, attached, that rejects the response and
> returns early if the computed offset plus the bytes the two writes
> actually touch would exceed the size of the buffer, before the offset
> is ever used. It applies cleanly against the current tree, and I built
> the file afterward with no new warnings.
>
> Happy to answer any questions or provide more detail if it would help.
>
> Thank you,
> David Fisk
>
> cache_type_store() issues a MODE SENSE(6) into a fixed 64-byte stack
> buffer and then computes
>
>         buffer_data =3D buffer + data.header_length +
>                 data.block_descriptor_length;
>
> before writing buffer_data[0] and buffer_data[2]. For MODE SENSE(6),
> data.header_length is the fixed value 4, but data.block_descriptor_length
> is a byte taken directly from the device's response with no validation
> against the buffer size. A device that reports a large block descriptor
> length makes "buffer_data" point past the 64-byte stack array, and the
> two writes that follow are unconditional.
>
> There is already a "len =3D min_t(size_t, sizeof(buffer), ...)" clamp a
> few lines below, but it only bounds the length later passed to
> scsi_mode_select() for the write-back command; it is computed after
> buffer_data and does nothing to bound buffer_data itself.
>
> Fix by rejecting the response if header_length plus block_descriptor_leng=
th
> plus the 3 bytes actually touched would exceed the buffer, before
> buffer_data is ever computed.
>
> Fixes: 6bdaa1f17dd32ec62345c7b57842f53e6278a2fa ("[SCSI] allow displaying=
 and setting of cache type via sysfs")
> Signed-off-by: David Fisk <lord.xidious@gmail.com>

[Severity: Low]
Should the pasted cover letter ("Hello Martin, ..." through "Thank you,
David Fisk") be dropped from the commit message?  It duplicates the
description and refers to attachments that are not in git history.

The description also states that cache_type_store() always issues
MODE SENSE(6) with header_length 4 and a one-byte
block_descriptor_length, whereas scsi_mode_sense() uses MODE_SENSE_10
(header_length 8 and a 16-bit length) when sdev->use_10_for_ms is set.

It also states that the min_t() clamp for len is computed after
buffer_data and bounds the length passed to scsi_mode_select(), whereas
len is computed before buffer_data and does not safely bound that slice.

> diff --git a/drivers/scsi/sd.c b/drivers/scsi/sd.c
> index 8a709c64d974d..b6b067475bcd0 100644
> --- a/drivers/scsi/sd.c
> +++ b/drivers/scsi/sd.c
> @@ -320,6 +320,9 @@ cache_type_store(struct device *dev, struct device_at=
tribute *attr,
>  	if (scsi_mode_sense(sdp, 0x08, 8, 0, buffer, sizeof(buffer), SD_TIMEOUT,
>  			    sdkp->max_retries, &data, NULL))
>  		return -EINVAL;
> +	if (data.header_length + data.block_descriptor_length + 3 >
> +	    sizeof(buffer))
> +		return -EINVAL;
>  	len =3D min_t(size_t, sizeof(buffer), data.length - data.header_length -
>  		  data.block_descriptor_length);
>  	buffer_data =3D buffer + data.header_length +

[Severity: High]
Can scsi_mode_select() still read past the end of buffer[] on the stack?

The new check bounds the writes to buffer_data[0] and buffer_data[2],
but len is still clamped to sizeof(buffer) rather than the space left
after buffer_data.  Because data.length is a u32, the subtraction also
underflows when data.length is smaller than the offset.

With header_length 4, block_descriptor_length 57, and data.length 256
(or 1), buffer_data is buffer + 61 while len evaluates to 64.
scsi_mode_select() then copies 64 bytes from buffer_data, reading 61
bytes past buffer[] on the stack and sending them to the SCSI device.

Also, if data.length is less than offset + 3, the response is not
rejected and scsi_mode_select() sends a truncated 0-2 byte mode page.

Following scsi_cdl_enable() from commit 3d676e458fe0 ("scsi: core:
Validate MODE SENSE lengths in scsi_cdl_enable()") -- bounding avail
with min_t(size_t, data.length, sizeof(buffer)), subtracting both
lengths after checking, and requiring avail >=3D 3 -- would fix both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/CAJiLh+2vnTBMm-rfOG=
LqbPKFU3khe1zahDUdRP_ErfcbqqMw6A@mail.gmail.com?part=3D1
