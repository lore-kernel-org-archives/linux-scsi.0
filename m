Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797890045;
	b=SNSuk2M1qWc9YLUOMraDXo3Qgcldo5nt8bqOfH+JejSD9aCjlos3v3PKD0xpCIXqNSn0
	 Ybj2d36l/L/nJ1+3LAt1fP0cne3q6Llhk/BWe+TZyQbBOGUPWb47kpQE1DWGunFrylChx
	 aqdgkn6CrFKGuC1ClDMSRu9FUCqDgq1o/X3DNrCLQjylW4qQrIP0b4k1FG61mQr4OFVAh
	 6gBtiilh9XStV8v8VJs6x2VAigKXJ/BjtVfCDi6pRKDO21HmkNLicJgOBCR+uxnBzlrUT
	 BSalIMuvZd4hMKsNQCjlNGBhaUQCUOCQ+sDPXK50T1ridHwUIlvVemVUM7Ojs1y+qYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797890045;
	h=Received:DKIM-Signature:To:Cc:Subject:From:In-Reply-To:Message-ID:
	 References:Date:MIME-Version:Content-Type;
	bh=cCuYsBjFBISVjb1yAMNIN/1VZmkJUhxptyd6JCMRSjo=;
	b=CP8wV9vWr4a0tZ2uCRbdj9Yxb4qlLUb/k/zm3AWaOo6d8TWoDSZtC+TafR56G/ZQOl+W
	 QkZdS+8vdy87wRe+KnPuBgbl4Gx5O+z0cCCIG2qEj2jgPpG13cat+N6+Cmbmuws9CY5qA
	 bZUL32MIeX5N/cuuXr+1rOnvNGBEQOiDMYm9DXpQ2OPDS2Pf0ZjiSJ7//H2mttph1LU+/
	 cLDaDbAfMcdVSjEIMMIOYc7PjUEE65rISbsBWkBqGtOLk+Uo3eZtFNYoi7QdeWoOpXFmm
	 mQOnw41UAl8mxUXb86mO/53sy+/Diwkglod8Mk8ZGmTffiSMiBfUz8g+pf3F6co7lPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AdB41MuL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13B06606A31A;
	Mon, 21 Dec 2026 21:54:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AdB41MuL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C0A51F000D9;
	Mon, 21 Dec 2026 21:54:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797890044;
	bh=cCuYsBjFBISVjb1yAMNIN/1VZmkJUhxptyd6JCMRSjo=;
	h=To:Cc:Subject:From:In-Reply-To:References:Date;
	b=AdB41MuLXEWUGudXcpfd0GWdPec6Q1hA7jWuoz3wnb2HyTBK9X9QtSThLPZsBvLNS
	 +hz8IGswIaD46YalJKRu65gBAGAja1mUS2mWIpHRL1n7wAf8H7BLrG4Mb3oIDemjOs
	 6aGsB/HXyqap/j+bIN1RVjqwrF1p0x9yGtgGff3cm4kN2SfyNa/vyfEZzIlG1llQl0
	 rSjDSeW+IGJ3CZongWVv0fHiUzrKpP67tu2iNP5Z1Wi+1Zp8LckXdNDgVkMhdHnCAj
	 J1OYeRBcuGC6ZLWXyNS56UGlIYpGeq3rkZ8DDFS7FkzqjDKd5GiBAaKTEQnc2Z4kYM
	 rw6arW6rKw+FA==
To: XinCheng Wang <26031212453@stu.xidian.edu.cn>
Cc: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,  "Martin
 K. Petersen" <mkp@kernel.org>,  John Garry <john.garry@linux.dev>,  Jason
 Yan <yanaijie@huawei.com>,  linux-scsi@vger.kernel.org,
  stable@vger.kernel.org,  linux-kernel@vger.kernel.org,  Bin Yu
 <byu@xidian.edu.cn>,  Shuo Qin <23159100078@stu.xidian.edu.cn>
Subject: Re: [PATCH v2] scsi: libsas: Bound the host name copy in
 manufacturer information
From: "Martin K. Petersen" <mkp@kernel.org>
In-Reply-To: <179764674802.5948.15185438668387031531@stu.xidian.edu.cn>
Message-ID: <yq1wlp2xpxy.fsf@mail.kernel.org>
References: <179764674802.5948.15185438668387031531@stu.xidian.edu.cn>
Date: Mon, 21 Dec 2026 16:54:03 -0500
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain


XinCheng,

> The SMP REPORT MANUFACTURER INFORMATION response copies eight bytes
> from the SCSI host template name. If the name is shorter than the
> vendor ID field, memcpy() can read past the end of the string, as
> reported by KASAN.
>
> Limit the copy to the smaller of the name length and the field width.
> The response buffer is allocated with kzalloc(), so any unused bytes
> remain zero.

Shouldn't an SMP response be space padded?

-- 
Martin K. Petersen
