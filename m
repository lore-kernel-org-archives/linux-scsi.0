Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.37.111.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616849;
	b=z43o4/N1gNb/FCSob8GWwVdvkkhXBVuu+TtxZM/fv7hMiE1t+Qf8iVMyKcQv1iSMQ7ME
	 XwF8C9BQD/r1mB4jZG13eYQx24l6LChUQ/uFf+XeY3O83+UY17ObRLOtWNeedGieHW90w
	 Li66S2CSDDjr9TIY0lE6NtAElA1BsS/kwFNbsE/+6eiI2BwFBqC0/bRbA5BTvvcCjZESh
	 emqZZOHmpQmbPBEutJnTIb5kdJplU5tS37wZgRoHBcgY9EFc1getNGIurcL/+0KxaYrT3
	 vNYHw33Mv8kVHvFk/66ywoMeuAhA2/QwSQm64t+1a127IJNRhjkr9VKVyJNqoTE83ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616849;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=kRr+2ujPSx6GLC9YAeG+VqdJjD3rIKy0zEDQrhyjFMU=;
	b=12iEeSCSGanT0t6Y7/Q9qHAREzHTCKzue3kwrsPBr/MV2QeRONP/y3aAO4C9vKW0WWTI
	 7v7i14xEXzpa2UY20hZvXK/PRbDHI7iHPiWaCCrT4cEuX0utSp4Sn8MzcufmJSTPaY4ZU
	 jd62jndHkqM2qz0sTzaXFAKAvsN+GQX3BATPZR9I93uEMMfuHDouHYR/UH05u9k6IT26G
	 rth2AwHP24iObJkE5AqlUmFpoX7XwecKWc46hjM2SNYvfotjXmMLKqDVZUP4u0t7HyQGZ
	 6WAx/TcNWqFjWmjQfjzLSe2jkecV3WuK9l6Ehv6ShpGlN87BYjisp6DCUgutbgD/wag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=HansenPartnership.com;
	spf=pass smtp.mailfrom=HansenPartnership.com;
	dkim=pass header.d=hansenpartnership.com header.i=@hansenpartnership.com header.a=rsa-sha256 header.s=20151216 header.b=K+gO124S;
	arc=none smtp.remote-ip=198.37.111.173
Received: from lamorak.hansenpartnership.com (lamorak.hansenpartnership.com [198.37.111.173])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99BEE606A32D
	for <linux-scsi@vger.kernel.org>; Fri, 18 Dec 2026 18:00:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99BEE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=HansenPartnership.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=HansenPartnership.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=hansenpartnership.com header.i=@hansenpartnership.com header.a=rsa-sha256 header.s=20151216 header.b=K+gO124S
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=hansenpartnership.com; s=20151216; t=1797616847;
	bh=+eQvefEDub+f9ZF1WtoMLKLRmBdavsgfkggf6vI3DWg=;
	h=Message-ID:Subject:From:To:Date:In-Reply-To:References:From;
	b=K+gO124SH//6qEoJ3Dqoa6Aa3bQx4dN7CHyv9rzTQb4IGKRCK8UvspJ3k1K1GEPvA
	 icVeb8KVualkDR0mY9PSdP1udPCObWAjd8Fh9YJ390f3jZ76ho9+K2gSGnTfWof/ZI
	 Ssgvqczm9tuLNmFjzS+DtTpu8YNN2PdAMi+HLyD4=
Received: from lingrow.int.hansenpartnership.com (unknown [IPv6:2601:5c4:4300:8521::8309])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lamorak.hansenpartnership.com (Postfix) with ESMTPSA id 2F1D91C039B;
	Fri, 18 Dec 2026 13:00:47 -0500 (EST)
Message-ID: <25cf03cfcd4b89d59e301157253a95134894b318.camel@HansenPartnership.com>
Subject: Re: [PATCH] scsi: bfa: Don't run bfad_im_queuecommand() under the
 host lock
From: James Bottomley <James.Bottomley@HansenPartnership.com>
To: Sasha Levin <sashal@kernel.org>, Anil Gurumurthy	
 <anil.gurumurthy@qlogic.com>, Sudarsana Kalluru
 <sudarsana.kalluru@qlogic.com>,  "Martin K. Petersen"	 <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org
Date: Fri, 18 Dec 2026 13:00:46 -0500
In-Reply-To: <20261218164810.3544404-1-sashal@kernel.org>
References: <20261218164810.3544404-1-sashal@kernel.org>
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

On Fri, 2026-12-18 at 11:48 -0500, Sasha Levin wrote:
[...]
> The queuecommand path doesn't rely on host_lock; the adapter state it
> changes is protected by bfad_lock. Drop DEF_SCSI_QCMD().

Are you sure about this?  DEF_SCSI_QCMD is a remnant from the old days
when all queuecommand routines expected to be called with the host lock
held and we used it as a conversion expedient when we changed
queuecommand to be called unlocked.  The fact that a driver has a
DEF_SCSI_QCMD in it means either it relies on the lock to be held and
needed to be converted (which nobody bothered to do) or we didn't
bother to audit it ... how carefully have you verified that it doesn't
need the host lock?

Regards,

James
