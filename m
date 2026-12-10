Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903111;
	b=u6JBLzJAzqZvzW18qPGhuqJtKF0uwBJIMj6FXD9SLI/6LQaIefc0NmiN8cDkhzcmQAOe
	 jOGrWlcQ1JsWybVT4mPJVpSXbC3jeiwJFziVDP7z/ek24SMh7o3q2GIblcuukylcl570x
	 VqTNXn+B7FyXOmvxX2y4+W9rwJ+KMaUgtt/kV5+W2q8y5Bh/zgndm/bmm3yuVaoyawnic
	 7uBNO9R9jkzk7zZHeUSYM89pt/T2qXTKUDl1oBnp46LzbIMq7pxYTXo/jK+BSDl2Di3/a
	 CAvTgduVaVnDcSM/msVPxv8kOlNyQYS3P5chyZKKhM0phkLIoyGo4vnjxLCy6un3Rqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903111;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CA80vRkw9lcczS2ZMm2ciz8Dxao1XXMBSe9eG9Y6CNA=;
	b=DDZP/NXhPmW2A9InSuwqYFVNiXnh0UYMgEiH0u++MW8V2zp+0t9rAkimjHJfuLrw5KHT
	 GialR2RTPcmsnuOthrtFaLk0BA32LzqCFpVEVeyXbryRzj2NKmM8oyJy69bW9wXQGZz4n
	 W9BvmCMxkaJTWI09a+Q5vn09QgNmykwt3eLsylIC37eSMv/MVarn0VJ9lrE5fOae+qbc1
	 yWAZURUGIu8uDWqw0XQf67HpUGZNOz7y/uqygs2nieJM54V48KDNVv0XH2btlwfUegIam
	 lSAdh5qsZSD4DFp/2SgnDazZowwYoChO36mMKqB05VB2VYzXXbZUA+RDal08sURqgrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Te8GDCKF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9530B606A32F
	for <linux-scsi@vger.kernel.org>; Thu, 10 Dec 2026 11:45:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Te8GDCKF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21E4F1F00936;
	Thu, 10 Dec 2026 11:45:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796903111;
	bh=CA80vRkw9lcczS2ZMm2ciz8Dxao1XXMBSe9eG9Y6CNA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Te8GDCKF+jBMnwaBlmhRp5xwGA9ilQgZzRRP1Mmd/zmhP4JBx4LEZsvdedA5eEACX
	 xzORA1ipIq4kY7Mx62Yr9ciCN44GlImCvgSoxleYkg/It94VbHvud3gK/NR/h1Tndo
	 RtwFQ05DKQaQW0lGO50wd0np297nVFZuUJJn59vZdXrjmiWP/1vDzfAxZCQDJtxlj6
	 HXRgTYnd3pduzE163aKW/C/s7cintQT0FxeKBFo0VuaWDhtNhBkjkLcquAzQOazE+8
	 +01UBUQr75l6bi98Auv1mY2SWyuG6OrLJegDkIpVeVh0eGH3a4AuzL3IohkUYLHBhH
	 YdQDrgcpfZlMQ==
Message-ID: <sashiko-outbox-260936@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] scsi: scsi_debug: check device type for leaf commands
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zhao Gongyi" <zhaogongyi@bytedance.com>
Cc: linux-scsi@vger.kernel.org
In-Reply-To: <20261210112830.87485-1-zhaogongyi@bytedance.com>
References: <20261210112830.87485-1-zhaogongyi@bytedance.com>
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
Date: Thu, 10 Dec 2026 11:45:10 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] scsi: scsi_debug: Fixes trailer cites 23f4e82bb9eb instead of
  eaa326f5a8e8
--

commit 7192e5b5cd12a47cd34b347a55e5d92a4f11433e
Author: Zhao Gongyi <zhaogongyi@bytedance.com>

> scsi: scsi_debug: check device type for leaf commands
>
> scsi_debug_queuecommand() checks the device-type mask for opcodes with
> attached definitions, but skips it for leaf entries. A FORMAT MEDIUM
> command sent to a disk therefore reaches partition_tape() with a NULL
> tape_blocks[0] pointer:
>
>   scsi_debug_queuecommand() -> resp_format_medium() -> partition_tape()
>
> Check the mask for leaf entries and return INVALID OPCODE when it does
> not match the device type. This also covers other device-specific leaf
> commands.
>
> Fixes: 23f4e82bb9eb ("scsi: scsi_debug: Add support for partitioning the =
tape")
> Cc: stable@vger.kernel.org
> Signed-off-by: Zhao Gongyi <zhaogongyi@bytedance.com>

[Severity: Low]
Should the Fixes tag cite eaa326f5a8e8 ("scsi: scsi_debug: Enable different
command definitions for different device types") instead of 23f4e82bb9eb
("scsi: scsi_debug: Add support for partitioning the tape")?

In the cited commit, resp_format_medium() still rejected non-tape devices
with sdebug_ptype !=3D TYPE_TAPE, and oip->devsel did not exist yet, so this
patch will not compile on stable trees without the devsel commit.

The missing leaf-entry check in scsi_debug_queuecommand() was introduced by
eaa326f5a8e8 and exposed when 5b0cb8c984bf ("scsi: scsi_debug: Move some
tape-specific commands to separate definitions") removed the guard from
resp_format_medium().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210112830.8748=
5-1-zhaogongyi@bytedance.com?part=3D1
