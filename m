Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798522017;
	b=SbEVjLk6uBecQaV8zBD+2BvVp9lmTjgsPMYzLfRmAFtYPTqcDBpN2p7evvzp8Z0A4tOQ
	 w5xkgrRfupj6c9Fga3J/5coPhoPqbpvBy3Tkcb07aHBYIK4ptD4dt3VvdNVpJqgkg5qPp
	 wgkuK7iTbdSnJ00JWVBnq8KIlBvWY53LEj3mmVghcPm66eGiFrSS2Z+un7o2c/Oc0RWRe
	 ojPl0ioRQpMoebvWVquHJUhbeCiA527SBIkxr8mnPOHp70RyDSanSYaR8HOitESNFJiBJ
	 SYPFgxd94l3oUIfp6zYXYJhQ8Ck/AK2SjuwKvzebeq5/RrFOQ+7f+037n0h6HH7gJqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798522017;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cutisXxMCWuIz5r75suLz6AbMjiGgF5wdFNBjHQc+Oo=;
	b=ygKIXVR4PoeLqYB5s5ytUa6NluumpxOVfrd6oIXbj55UVZcV8YMmlzDpu9tXv1gcqIIH
	 braN45b4Gg5AHi21KeL3gaH3xA21RfsWwg+g+AfA2nx6vU2zDn+EHUxtd75DSUtGkheJE
	 nFQSvNxsQZtIwbrw8VMYcExSlgCiTzDkZ2SynjZJRUauHKHxAEOXUoYewtHpsi5n1mXP4
	 arNu16C5Kbk/vrEdqmguuAdNClBLI0aWu+syX46CRWt7EvM0KARM5aUoQArI88g1k0IOf
	 9ilyHSH5xlVBa9ehYAP2tO8otCtCCB5y6nS/eGcRiOMn6v/CpdF8Y+UWOcToFR19CAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ESmFyqQC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E69B5606A31F
	for <linux-scsi@vger.kernel.org>; Tue, 29 Dec 2026 05:26:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ESmFyqQC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 748221F000DA;
	Tue, 29 Dec 2026 05:26:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798522016;
	bh=cutisXxMCWuIz5r75suLz6AbMjiGgF5wdFNBjHQc+Oo=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=ESmFyqQCxvXU9FrL36w58o4UE9prnOCC7s2k5bfX2Gn6AAZc058275kOi/aivAeHE
	 PWwTLFJU9NNkHdTYd5iP4Q30oYCtadHxiWzo0YUVnM5jr0JxK4qzBdq8G45XFcEIyx
	 vuFKemridg1tk+nZp8K3C0vFnjPDeYqBxZvdlqyFs3zvZRQTENWXAHLk/OmYsLnssg
	 E0w9jmCiOFrhOXW0BO+HhijMEhMnhEO2fN7bCsELL+dJxBT7ry8YLhaTvCj3hR0jwG
	 Pypq5z5eaPFo62TdrPF7u2WTAQY0VtmSZysKn1Tqno/Yn6Ca+WgadBghgahc7GFAut
	 Ydh52RAbOayjw==
Message-ID: <sashiko-outbox-291177@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/5] scsi: sd: fix race between
 max_write_same_blocks_store() and sd_revalidate_disk()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Damien Le Moal" <dlemoal@kernel.org>, linux-scsi@vger.kernel.org
In-Reply-To: <20261229051702.297405-3-dlemoal@kernel.org>
References: <20261229051702.297405-1-dlemoal@kernel.org>
 <20261229051702.297405-3-dlemoal@kernel.org>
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
Date: Tue, 29 Dec 2026 05:26:56 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] scsi: sd: commit message misattributes no_write_same to struct
  scsi_disk
--

commit 3d1666d5b89c5f6428cfa31b1483dc3df26f4761
Author: Damien Le Moal <dlemoal@kernel.org>

scsi: sd: fix race between max_write_same_blocks_store() and sd_revalidate_=
disk()

This commit moves the updates to no_write_same and max_ws_blocks in
max_write_same_blocks_store() under the queue limits lock acquired by
queue_limits_start_update().

> Setting of a SCSI disk write same support (no_write_same and max_ws_blocks
> fields of struct scsi_disk) may be done from max_write_same_blocks_store()
> or from sd_config_write_same() in the context of sd_revalidate_disk().

[Severity: Low]
Is no_write_same a field of struct scsi_disk?  It is a 1-bit bitfield in
struct scsi_device (accessed as sdp->no_write_same), while only
max_ws_blocks belongs to struct scsi_disk.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229051702.2974=
05-2-dlemoal@kernel.org?part=3D2
