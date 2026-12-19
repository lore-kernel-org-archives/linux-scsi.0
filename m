Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.37.111.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797694572;
	b=Cr9fX4tpmtvnbOg83+ZX9VJGdZjqhUqMgCfSKw+OeTcPU0nKEHB8+V1gRhZRp81TqLGh
	 UY0OZ4w6Y/3lahmC0YGyYFUa2Kp37EMOVb4/9Udagu5Xrt+3JSwN7aS6CNt/DFRPPkv73
	 lKgE0FP/E8v/MLh7Qo45MXk5KEC0rtPCeVH6qOL5poGcAySKwYDV+u5SN3yCEYIkAoBtg
	 iWqnEb09+64RIwfk8HeInD9Lott89ryMzVGRI4fvnUrt2kNn0fK0xtlkaZbp4eOHhuaA3
	 3v2LhOH4AoEr7AsnF99hoeCF2mx8zLnOgUZoikr0cG0f4QC9pv1MO3d3crIAuMTYAeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797694572;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=NotW6t0ddQcLZfb0VFXKQYDthQ4gnHaUbga9LPcZeCI=;
	b=bwgrt6ggrtI932JFaNm9tHJVQ2KxYPghr2Ftzz1U+ChQPbBp/SSDbVv5QOOB+5Uv1jpt
	 9LYob9r9hzIE45GdCpu5olqgRpb6VF9atcw0OPrzwcrm7R0DwLHZf7y8OqkxLxnEYKDbr
	 AwQMO6SNhiqbfdafoOra8wN7PivYK1VokPz2jOUp8EXikN8/toDYJwB738J56lzfxigxR
	 u04i3gFEYcMT6f1OCnUkK7yIIEeS6CZ/N5BTijFUyHekGEH1Yt4smn5NkpNSQ54zqCs/3
	 2CPTHC9tr9rfzHWr0H6USOM54nMZdjjujGORkFGxCAkU6cmIo/u/U48tMUltClALTLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=HansenPartnership.com;
	spf=pass smtp.mailfrom=HansenPartnership.com;
	dkim=pass header.d=hansenpartnership.com header.i=@hansenpartnership.com header.a=rsa-sha256 header.s=20151216 header.b=kDf3lRf7;
	arc=none smtp.remote-ip=198.37.111.173
Received: from lamorak.hansenpartnership.com (lamorak.hansenpartnership.com [198.37.111.173])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66F90606A32F
	for <linux-scsi@vger.kernel.org>; Sat, 19 Dec 2026 15:36:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66F90606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=HansenPartnership.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=HansenPartnership.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=hansenpartnership.com header.i=@hansenpartnership.com header.a=rsa-sha256 header.s=20151216 header.b=kDf3lRf7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=hansenpartnership.com; s=20151216; t=1797694570;
	bh=i+BeKr2QdyL9cv1CcRREw1CmRiz496+IzkTrbvRS/5w=;
	h=Message-ID:Subject:From:To:Date:In-Reply-To:References:From;
	b=kDf3lRf7SZ41D3q7dPb9nssdx3No6Ev8YjaIp7EiEId3bSMYEMOWxoaUffcPgOBMx
	 dD9swcskka3zjAIjGJ3qRnDlGZmLB+0FMsPrLLFndEe2nHHjRQgh8ZQrkz5W9Vs9Mq
	 B4FKpoYK5hqxGca25Gd8hXjbrmipqEmdTjd03ikQ=
Received: from lingrow.int.hansenpartnership.com (unknown [IPv6:2601:5c4:4300:8521::8309])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lamorak.hansenpartnership.com (Postfix) with ESMTPSA id 14A331C0848;
	Sat, 19 Dec 2026 10:36:10 -0500 (EST)
Message-ID: <5a9c6ae6b1a39df301aa508e4fe5a0e063be86c2.camel@HansenPartnership.com>
Subject: Re: [PATCH] scsi: bfa: Don't run bfad_im_queuecommand() under the
 host lock
From: James Bottomley <James.Bottomley@HansenPartnership.com>
To: Sasha Levin <sashal@kernel.org>
Cc: Anil Gurumurthy <anil.gurumurthy@qlogic.com>, Sudarsana Kalluru
	 <sudarsana.kalluru@qlogic.com>, "Martin K. Petersen" <mkp@kernel.org>, 
	linux-scsi@vger.kernel.org
Date: Sat, 19 Dec 2026 10:36:09 -0500
In-Reply-To: <20261219113622.1532093-1-sashal@kernel.org>
References: <20261218164810.3544404-1-sashal@kernel.org>
	 <25cf03cfcd4b89d59e301157253a95134894b318.camel@HansenPartnership.com>
	 <20261219113622.1532093-1-sashal@kernel.org>
Autocrypt: addr=James.Bottomley@HansenPartnership.com;
 keydata=mQENBE58FlABCADPM714lRLxGmba4JFjkocqpj1/6/Cx+IXezcS22azZetzCXDpm2MfNE
 lecY3qkFjfnoffQiw5rrOO0/oRSATOh8+2fmJ6el7naRbDuh+i8lVESfdlkoqX57H5R8h/UTIp6gn
 1mpNlxjQv6QSZbl551zQ1nmkSVRbA5TbEp4br5GZeJ58esmYDCBwxuFTsSsdzbOBNthLcudWpJZHU
 RfMc0ew24By1nldL9F37AktNcCipKpC2U0NtGlJjYPNSVXrCd1izxKmO7te7BLP+7B4DNj1VRnaf8
 X9+VIApCi/l4Kdx+ZR3aLTqSuNsIMmXUJ3T8JRl+ag7kby/KBp+0OpotABEBAAG0N0phbWVzIEJvd
 HRvbWxleSA8SmFtZXMuQm90dG9tbGV5QEhhbnNlblBhcnRuZXJzaGlwLmNvbT6JAVgEEwEIAEICGw
 MGCwkIBwMCBhUIAgkKCwQWAgMBAh4BAheAAhkBFiEE1WBuc8i0YnG+rZrfgUrkfCFIVNYFAml2ZBI
 FCS3GUMIACgkQgUrkfCFIVNZKjQf/deRzlXZClKxTC/Ee2yEPqqS7mm/INUA49KdQQ5oIhSxkUBy0
 9J4qjMIo5F8ZFkFTqikBqeL35LKu7O7rn8WETfX8Bxvos3HUsl3jHo34DES4MUFIpoQPgtiLRGwLb
 K0cVCAArR2u2qj4ABmTRrs1I1kvdjEw6gatOuXtEe/j5O2fvfzTq9GBr0Q3n2IAsFXi4hLlx6VPE8
 tyWUZ8BWJKtih3JAeUiXFvASL3McV0rV9RnU0VbjEQEhSE7PMYhWpnDC9AyBb0lXJllQRvC3NSkUB
 8KVQgNNxRPss0WE/nBoZ4dFA42jTyzTz8lNylxZoAWV7WJb3QxVg4oCodRVrxxrQhSmFtZXMgQm90
 dG9tbGV5IDxqZWpiQGtlcm5lbC5vcmc+iQFVBBMBCAA/AhsDBgsJCAcDAgYVCAIJCgsEFgIDAQIeA
 QIXgBYhBNVgbnPItGJxvq2a34FK5HwhSFTWBQJgS5mYBQkbNYS9AAoJEIFK5HwhSFTWBpwIAL5Bk3
 5FB34U6iHmDzzgdCbxLTs43T/YQyJpcGIvopBvnI/fDY8oSG6Df64/O6B+1R+A8TDp6ZG5ysUWnCC
 6GuIaEHemBYkitMPglR6+sGCMQY7O0mlsPvdssvKK1KI9Bno4VU6ogaF2qVzefSqg1Djmf/DcsxWP
 rI/jdJ8FB5AYR2rjIdDFc+zRdAJuavo1/anyY2wgpFh/3R8IOYAEfWV9nGgYkf9+tA4EIn1sxE0I3
 L5oW2N3mbyRrkzuBwO8ztMCwqEPk7moWzhokcZqMXiAIahaZdkashJC+s2X2RZSGCy+g+pvY5NN4B
 BVG5XwLgVBqbHMTcxE0fbmPqz+q6O0LEphbWVzIEJvdHRvbWxleSA8amVqYkBoYW5zZW5wYXJ0bmV
 yc2hpcC5jb20+iQFXBBMBCABBFiEE1WBuc8i0YnG+rZrfgUrkfCFIVNYFAmODZ5ACGwMFCRs1hL0F
 CwkIBwICIgIGFQoJCAsCBBYCAwECHgcCF4AACgkQgUrkfCFIVNZu0Af/TzvL2/NdgAcw9uN3x60H8
 jc4QUq14VpxcFEFEMpcj1morkX/G93V+56HBBaXZj+yK8PhxIA/SIz+sU7C/0YvKuvzakP8ZX/7WJ
 e32SOUtjfr/VTaqjIBzNj6OxLvZpmNbBw7s6DwhhNpHOWqJ/1ml+PtDRDV71IB58yVqQjp1xlNKVl
 ZppcJ5908EJzsFnRIVjiQiDSKoppqB2BCibBbrWcln7CiWMyOC/cco6SIn6twH+f7+aivJ3xGcOE2
 a9gBKF5rNi9TBoX9oyPmshv/TDmnohsVrH7AYXlGYfZTk15SWEiROh1QX8/uD9wl/gcIv5EDUpT/F
 L2jzOsA5663bw==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2 
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sat, 2026-12-19 at 06:36 -0500, Sasha Levin wrote:
> On Fri, Dec 18, 2026 at 01:00:46PM -0500, James Bottomley wrote:
> > how carefully have you verified that it doesn't need the host lock?
>=20
> By reading the code. I don't have the hardware, so it hasn't run on a
> real adapter.
>=20
> host_lock can't be what protects the adapter state here. Each bfad
> has the base Scsi_Host plus one Scsi_Host per initiator vport, all
> sharing this queuecommand, so only bfad_lock serialises it across
> them, and the HAL calls in the function are made under bfad_lock.
>=20
> fc_remote_port_chkready() does read rport state that the FC transport
> changes under host_lock, but lpfc and qla2xxx read it unlocked too.

But you see the risks here: you've found a theoretical lock inversion
deadlock that no-one has apparently ever run into and to fix it you're
proposing removing a lock this driver has depended on since its
inception.  If you've got the above analysis wrong, every user of this
driver will be risking data corruption.

Of course, the other possibility is no-one cares because no-one's
really running this card (which was last produced in 2013), so perhaps
the better course would be to remove it.  It's an enterprise FC (or
FCoE) card, so it's unlikely the hobby users who have old hardware
actually have one.

Regards,

James
