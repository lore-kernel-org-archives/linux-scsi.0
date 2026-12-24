Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798083459;
	b=MkEBvnNyH5n1MMS7VWX+/cGP0nzvi19KQWFybO/npP18tGaS+LdIhqWVgDH2h/SgZW9N
	 eNQYc0Dk75PXMC6gV2JTbmmI+oHDWGq9Ojk8tlL7KU9e6FV9pxi1WhokROw70OnbOuiiG
	 Cz6kfj1WGgEsteFabRS6k3p3d3jDly+YRuKSohB7E9EOXnrMitqeKVsEn1B8t2wcfeoeZ
	 bK9bjMxgIqykUb/rwdA76n6Q9R+qoH3jEllyVCDTFOUb1360Ho7smlVheMNzPQrgUiZSl
	 ZKrjLmO2q8cHLCJwd/kW2PA72yy5FHZEvyZgAfuz9on90dM85nbt4gjMa0aWxfVuWBg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798083459;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=sih3zvHf0wFd3bxvFIyo1DL6KvsrkxYFXXYfqQeriNM=;
	b=lgKMpIq/CoAiXIwJpOl1pBsO9NWxec74+35kwGrLIXoDdhO4SA2UxUNeS3WVxDuXshJK
	 fRXtmOrCQm9JOi0CyG7zCa1vpn8UWwneYIR9rEu0pteu9DBKfrvZKY16KqSlkJSOL/060
	 mNyKOZIyHDmxPCRna9CunGyjjjLQ04zgoOMhddiJyB3qKMhJJhOv+k/r36HsGvSUCZ0FK
	 OeXm2dyHdgTAn1OyORg40aie6f76f09BzjV0z8nICgwc7OVqKJJy7e2o84XCy3aembbTu
	 nBPq0y10OW0RnXXqVUZ1eEuMKAxFk/HgSTQWSY6j4nUrH48pGxLVy1egvWV+Bg6higA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=enser.io;
	spf=none smtp.mailfrom=enser.io;
	dkim=pass header.d=enser-io.20260707.gappssmtp.com header.i=@enser-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="oq/RUfwR";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25E4C606A31A
	for <linux-scsi@vger.kernel.org>; Thu, 24 Dec 2026 03:37:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25E4C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=enser.io
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=enser.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=enser-io.20260707.gappssmtp.com header.i=@enser-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=oq/RUfwR
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-67ff65fec69so354809d50.0
        for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 19:37:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798083458; cv=none;
        d=google.com; s=arc-20260327;
        b=odnm3RXLZVH+H23KgpfxEaVnHmafunnu5ntz78ZOb/M/WNPR+XT6xH+MmfafQ3CoLc
         3k5UOkYOLz204wHz28hu4lMy9XZIbEgiKdvOjuyffmzBXrBGKd1+XQj3BnRcPXnK5BJM
         F37geGy7RfBSx+Pq/7aNHXpfc+H5PkqL78UaJRyxZwykG95IVaKoYT6zwoPwDXhgaPKQ
         aN6cyreIYAy8a1UNTdbBrZLYRrYiEY4Yhs9U2S+FHEJIugXb/hpwFO4G+FSn+00ESKIl
         +ciC7fnHyJgVB02053nwgzx/z09NuYGLubW4fMUQ5KmwrPmIbAuivxWg/1lMNO1xquUn
         T9jg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=sih3zvHf0wFd3bxvFIyo1DL6KvsrkxYFXXYfqQeriNM=;
        fh=p4E0uSWFo01Ofr7Ymjj/KZrslCrJV93yMPkE1++TUMs=;
        b=idYbRkCU0AWXAqwpickNMzjfpZaJqaZjhHhcHN/UejZaYPmsLXyncw5g7mjJXtNjYR
         3GF0nIockK3caPYpGIR7UeyYjKi9xy0vM4MvpNdH6Sz4E2iHmgc2m04y50RD6c+j6ppJ
         j4i9K2jykDoKStcWpjMuTUZucVPuIxk+ORqHyeDYq1s5An4Tuznloo13nx3p4QVQvxZP
         K1vgOL0kNxPfwpzX+steky6xgULDNrrqBW6OWqYXzukuaz+55F7oAHhI4r6rvyMfqa0V
         Np1Hch6VUf+e8IpNanz9aVneJHtVsXbDS6irXmrb5sRCJ//Dg4zlCypTK2fofdvEtOUh
         Oa4A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=enser-io.20260707.gappssmtp.com; s=20260707; t=1798083458; x=1798688258; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sih3zvHf0wFd3bxvFIyo1DL6KvsrkxYFXXYfqQeriNM=;
        b=oq/RUfwRme8xMooZDLjyCqcxFcw6Qb3/sb29GLWliczclGQOgEozUoXroATMwh5PBx
         rXCcO9/MGIbHW8JHesvD6ZZQlSplqmh6ln/8gEab9acuyBFmcDOdg7KB6dIXKekDQvCH
         ExA9Sriuy0f4fIr6CRcemeXE2tMZ86WtAvP8rsLqnWLLWnrsfDTh3JirP5Bac1PvKUhI
         wq6+TDsmeTexRIi8W546lmkD2r0jLFid4wzU5WNwpl6QSxCV4Ero+5bWACQp+IOc8+Xz
         1k6tzaAlWhKP8AeY5ZzmA01peLJBku/1fPF0PS4kTDcZDSDAtk6OC3rl2nXzM4HnsfJx
         et8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798083458; x=1798688258;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sih3zvHf0wFd3bxvFIyo1DL6KvsrkxYFXXYfqQeriNM=;
        b=n0iBwf9HE0Ebn4pCvNtIj7tHLRbS7HOX5UpvMNIqR7EVsFVFVvthX7vQ93tVP2Nbvy
         I+F3IOV01pMtWK9F4Cya4MX9tqtBuopYC/XnZRvKNjtGTB11EC81N7l6bxhpWc0m4nYC
         SnKieJD0fGaCG6mkaP2F2xN27J4M3hLkaz48bVA++VJJvErI6mGfbB/Q20Km8oPCET4a
         VAoLGs7CnQveYCnJtZxSGxPZEzqD33d0OEO+7Hdj1z+UJjl3+TgT3vd+Eh/gVj40UTrV
         eUWjONXIsZIWpLS5PXulA4LCJYyAmyEphvWYjOuBJzhOUe/c6BXV97qspLnXwDa1aVb2
         ZnvA==
X-Forwarded-Encrypted: i=1; AL+hErHcFXJSjDIwF6bCs2UgKxSL8cEGjz43p7IYc8vNMUoS2hZyO087mss82vaQ3iy5HEaC9Z/ga+YA8ete@vger.kernel.org
X-Gm-Message-State: AB4q+uF6xPP56FATpBSXnLNXzBc9AlBNy7WvVdQSzg2HjimKdpnXLbML
	iStWh6tkxaDBBKCuxzbNqDeY72ulJEv/qoYtrLR27NvGPa/FaFRQnUq+wVEleAcKmhg0bDPWB6v
	BhFqQk1+F1P7HdO6OfqPQ2kxiyFwCEMcFJBw8xAjlPA==
X-Gm-Gg: AZFdTZcW+YqWV+cN9RJtAdVZUBkyvcopKjhZxk1xMZWlG2zi4wgRUYZaGrH8nKeVBMK
	n083ztPexZcazHvR5wruCoWopkYuHengWVbnPaATFaO8LcdRcZCh7Fit5QTOCD5o3mtwv0HocyS
	LfYmmxjPrPrHVKDS0V/vEOQu0r1LCR68+mu1tmdGuM7t6/bzhNiHJvDdxEU42CFvAuC1RQB0kgx
	fvSlny0FxkjQJL8SMSqGAuXh9hadB+g/trLYGv7WGROivxfCiQiGzB95leguZz17h8zahYdudp+
	LpoDZXff+mreaWfYX6Felp82UVGo2aC6s5FiewuxGD4nTNl+1ZcoLk7vk+E5GLnECFnkObeGe/i
	ntaTIOzyinQcG+kvqjhSIrez4B7f6NuFi+WlJMKyXKNfyYjDgQcbfqsM+qg==
X-Received: by 2002:a05:690e:b82:b0:682:2069:9fba with SMTP id
 956f58d0204a3-6822069a416mr3132426d50.2.1798083457876; Wed, 23 Dec 2026
 19:37:37 -0800 (PST)
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221-b4-ufs-wb-v1-1-b1067b70486f@enser.io> <d9c80e46cb122a1641e7f820cfa5fc31b37c719e.camel@iokpp.de>
In-Reply-To: <d9c80e46cb122a1641e7f820cfa5fc31b37c719e.camel@iokpp.de>
From: EMCP333 <emcp@enser.io>
Date: Wed, 23 Dec 2026 19:37:26 -0800
X-Gm-Features: Aa3M54oAQEtDdovdX1r8ueVVUytkfuXErdg1DS_u1g4DubrvX3H5YkCq6S6F8_U
Message-ID: <CAOY-3nDpCdNM1FPsWwL1A8f6E1pOq=4NL8EoUAvufv4DZ4V=LA@mail.gmail.com>
Subject: Re: [PATCH] scsi: ufs: core: Stop reading dCurrentWriteBoosterBufferSize
 once it is unsupported
To: Bean Huo <beanhuo@iokpp.de>
Cc: "Martin K. Petersen" <mkp@kernel.org>, 
	"James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, 
	Alim Akhtar <alim.akhtar@samsung.com>, Bart Van Assche <bvanassche@acm.org>, 
	Bean Huo <beanhuo@micron.com>, Stanley Jhu <stanleyjhu@google.com>, linux-scsi@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 23, 2026 at 03:36:36PM +0100, Bean Huo wrote:
> What is the model name of this UFS device, and do you know other devices =
with
> the same problem? If it is only this one, I prefer a quirk.

Hi Bean,

Thanks for checking on this.

It is a Samsung KLUDG4UHDB-B2D1, revision 0090, in a Galaxy Tab S7+
(USA SKU). I do not know of another device with this problem.

I will send v2 with a quirk for it in ufs_fixups[], and with the
commit ID you gave.

Manivannan, that replaces the runtime check you reviewed, so I will
not carry your tag over to v2.

Thank you both,
Erik Peterson

On Wed, Dec 23, 2026 at 6:37=E2=80=AFAM Bean Huo <beanhuo@iokpp.de> wrote:
>
> On Mon, 2026-12-21 at 07:45 +0000, Erik Peterson via B4 Relay wrote:
> > From: Erik Peterson <emcp@enser.io>
> >
> > With WriteBooster in "preserve user space" mode, ufshcd_wb_need_flush()
> > reads dCurrentWriteBoosterBufferSize on every runtime suspend. Some
> > devices do not implement this attribute. Since "scsi: ufs: core:
> > Fast-abort unsupported Query IDNs" [1], ufshcd_query_attr() returns
> > -EOPNOTSUPP for it, and every runtime suspend logs an error.
> >
> > On a Samsung Galaxy Tab S7+ (wManufacturerID 0x01CE, wSpecVersion
> > 0x0310, LU-dedicated WriteBooster) running next-20261218, this logged
> > 240 errors in the first 28 minutes after boot:
> >
>
> your device is UFS 3.1. WriteBooster was added in UFS 3.1, and this attri=
bute
> came with it. so I think this device does not follow the spec. Normally w=
e add a
> quirk in ufs_fixups[] for such a device.
>
> What is the model name of this UFS device, and do you know other devices =
with
> the same problem? If it is only this one, I prefer a quirk. If there are =
more,
> the runtime check is OK for me, but please explain why in the commit mess=
age.
>
> That patch refered is already merged, so please use the commit id:
>
>    d1fa5cea5dcd ("scsi: ufs: core: Fast-abort unsupported Query IDNs")
>
> Kind regards,
> Bean
>
>
