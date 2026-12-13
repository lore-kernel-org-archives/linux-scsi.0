Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.37.111.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797185922;
	b=a48c3OizXWC1KZ3akILXXtGrNpdgiAZtXJz2fs0RYpZ2G2WPtR8gowY9/CUNBInpnO+Q
	 3S3a3kPxvKG4HggDwu33ktCQLtUwnLch8zSFmjog7Hl+gjYtzQaFh6wccDLUQfIHIDYde
	 heM4RAZuBYf/AHcpY3cnpTke6dgnTVSgHkY0ruATXy5/ZIgMcPUJGRsBLdeFVIsrty4pn
	 J+zIn5+tCco4G5/vlxieiNqvoqG6Uuos9bpQ/1DBND4GrYYH73d1sN9QWOpGOLYAPVfWR
	 webhtPipdrpzYcE+nNxVISlC22OPHqunwy5s5mHVAxJT7w0hG8bggWe6dZLjE+VBRQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797185922;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=tUzZRbDBHjEW9VZqNjJ4XSzOTJBkMP4lfkYm+yGvaw0=;
	b=4yc0WeZDIeRuCtBvT4G/YMsVCHUeIepPc4vOCHE1kwVwCNf1bfNKgm2ZkZ3burB8/rjl
	 oFnNUtyVPHquWzrVHNXuncd0QmhNyzgS1/Yh4+V8ZwuMJI+1+Ua6CvjZ0IhqzLWya3/WN
	 nB/Zj4y1DvZBNyNYwZ2Ifs1LbVr/yUTEcrI/qv+4mk42hFcYfZqJS2vHFZM5E3JDkn0e+
	 3aOeY/X2JdG0gGXjTCArgYK6nCTwsvcJqVJhSk8e8xqDUrI8s7tAm+ZRfkO+baBrsQp44
	 4YxuhxtcXxgOR/2aElOoR3YmM4IR20/6EpabECr+efrcURthOiCQonF+tpyX/dDzNtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=HansenPartnership.com;
	spf=pass smtp.mailfrom=HansenPartnership.com;
	dkim=pass header.d=hansenpartnership.com header.i=@hansenpartnership.com header.a=rsa-sha256 header.s=20151216 header.b=e5fRbyJl;
	arc=none smtp.remote-ip=198.37.111.173
Received: from lamorak.hansenpartnership.com (lamorak.hansenpartnership.com [198.37.111.173])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 943A5606A31D
	for <linux-scsi@vger.kernel.org>; Sun, 13 Dec 2026 18:18:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 943A5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=HansenPartnership.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=HansenPartnership.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=hansenpartnership.com header.i=@hansenpartnership.com header.a=rsa-sha256 header.s=20151216 header.b=e5fRbyJl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=hansenpartnership.com; s=20151216; t=1797185920;
	bh=mmuVNyWkCizCgftU+UnUbz+5PkIELKrMKc6fwTiNrGc=;
	h=Message-ID:Subject:From:To:Date:In-Reply-To:References:From;
	b=e5fRbyJlQzJj+DcepwtYFZcOz02wQhXjDriM1WkMm+FtlgWvTFHsA2Rq4PVT0gyTx
	 KSBlYmdaPP22XydLgaWNX2tdShx+ccqH5fX7lh8yl40tkKhrKZ1rGkjsJEyMrMtnVp
	 G/ze0AE1pgAxMybTeyGXRR3xy4swiJQGBr+Yih9k=
Received: from lingrow.int.hansenpartnership.com (unknown [IPv6:2601:5c4:4300:d341::8309])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lamorak.hansenpartnership.com (Postfix) with ESMTPSA id 5A1C01C056F;
	Sun, 13 Dec 2026 13:18:40 -0500 (EST)
Message-ID: <83dbcc70f4dc466baa9d993e3c5014cc22482fc7.camel@HansenPartnership.com>
Subject: Re: [PATCH] scsi: sd: Drop signedness checks on freeing disk index
From: James Bottomley <James.Bottomley@HansenPartnership.com>
To: John Garry <john.garry@linux.dev>, mkp@kernel.org
Cc: linux-scsi@vger.kernel.org
Date: Sun, 13 Dec 2026 13:18:39 -0500
In-Reply-To: <20261213181248.248301-1-john.garry@linux.dev>
References: <20261213181248.248301-1-john.garry@linux.dev>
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

On Sun, 2026-12-13 at 18:12 +0000, John Garry wrote:
[...]
> --- a/drivers/scsi/sd.c
> +++ b/drivers/scsi/sd.c
> @@ -835,8 +835,7 @@ static void scsi_disk_release(struct device *dev)
> =C2=A0{
> =C2=A0	struct scsi_disk *sdkp =3D to_scsi_disk(dev);
> =C2=A0
> -	if (sdkp->index >=3D 0)
> -		ida_free(&sd_index_ida, sdkp->index);
> +	ida_free(&sd_index_ida, sdkp->index);
> =C2=A0	put_device(&sdkp->device->sdev_gendev);
> =C2=A0	free_opal_dev(sdkp->opal_dev);
> =C2=A0
> @@ -4698,8 +4697,7 @@ static int sd_probe(struct scsi_device *sdp)
> =C2=A0	return 0;
> =C2=A0
> =C2=A0 out_free_index:
> -	if (index >=3D 0)
> -		ida_free(&sd_index_ida, index);
> +	ida_free(&sd_index_ida, index);
> =C2=A0 out_put:
> =C2=A0	put_disk(gd);
> =C2=A0 out_free:

Might be worth a comment so we don't fall for an AI patcher putting the
check back again ...

Regards,

James
