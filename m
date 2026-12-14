Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258927;
	b=y7CIerFZeIvIJ76vYdaPrjTjPDQ6iKnEBPlOPIrBHTiznKLarx5T3VDqI9MhhwPhnV0w
	 7rQgIaFWtlbmQFJwIS4bnoKEd/VrAuBmaTpSOIot3nY/oc0JSSY6NtOIhp+SSBkbSTnPg
	 KTjCWIGLTWTfFtBucQRct4zPZV3ufxKX4eTXDDh+dLdx6iPI9VnY3coFIBv/YmZEvgXqt
	 ltEV0j2uK1Vfvp/uKrLlNRUEw7d0Q4dEGhfJMLJ1ewL+Zq3AdCN+ARs/W3ISBOhiRbQzz
	 rkA7KtXCoS1GyFOQpcZ6W/3kf3wTrFLVs/6PUTntp6PpAMnYWzlwc9mck74uXAc7P7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258927;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/vOLkMjFRmBPg+2fKKXRWYsHpP+p4eG/2g+ppqM5AUU=;
	b=UYdBS5OQtx5vwrUlz90B79RLrkEe2Y5121SIwyWXmNqkj/F1e/FlhFGJ43qB29eUCDCT
	 d593N6XttIte3K87PruutW7M3a/fI/1ob41fhmr5SaUCc9EoPjuBKocxsJ9Tb/0IiRT8o
	 Jk9IEQTGmGOBQ+cnFr8LoznsBIfyF7mvh4bVVfArVxOfSwQo9Svz01noBZc4NK2rTSOlq
	 ruDXXRvL2amCEnW2U/EhXM9w5iEVmUWEm1MUKscSMs+74/Pdh7L/MppH7tp+H5cp0ZQx1
	 af2gjwzN0fybTrFupfO+JZoMPeMu9BzAilrX2b2xkOkksJskVHaFY5zcH+T6HeDCMBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JMF52WeH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08443606A31D;
	Mon, 14 Dec 2026 14:35:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JMF52WeH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD0F31F00936;
	Mon, 14 Dec 2026 14:35:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797258926;
	bh=/vOLkMjFRmBPg+2fKKXRWYsHpP+p4eG/2g+ppqM5AUU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JMF52WeHKmMTm3SdDCRC1vuwek/5lJFqMnfh3Z/DUUMAvQ7y4vtn7DkHwYUUW5dIa
	 x53O+pEbKgXOkESB0OqU1iT9dUZgN/i+tjyP2E9LQJF+StEK6i+weNTk/tIx5a9trh
	 TP2Obi/v/+UM7aYohXKxLjPCjnJHxI4cWAkkgEefTxmuZcvjGhVWr+evjujXO/aIxR
	 4aSPoiVzS6iXWL8wWXqsUf6mygcI+hdjx79b1YjBv2oQoAbWng9HbDxfX8S0jajL+s
	 zlqWoscdikmSmsqCzJHmyFMtANNSPYYahcfVK0hjUd3PRDZCGvZZoRPBkhXmj41Yzx
	 0JNYnUzP13aYw==
Message-ID: <sashiko-outbox-268707@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v5 01/16] ipv4: introduce CONFIG_IPV4 to
 decouple the IPv4 stack
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fernando Fernandez Mancera" <fmancera@suse.de>
Cc: linux-rdma@vger.kernel.org, intel-wired-lan@lists.osuosl.org, linux-nvme@lists.infradead.org, linux-s390@vger.kernel.org, linux-scsi@vger.kernel.org, target-devel@vger.kernel.org, mptcp@lists.linux.dev, linux-security-module@vger.kernel.org, marek.lindner@mailbox.org, sw@simonwunderlich.de, antonio@mandelbit.com, sven@narfation.org, "Chuck
 Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Anna
 Schumaker" <anna@kernel.org>, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261213142444.4623-2-fmancera@suse.de>
References: <20261213142444.4623-1-fmancera@suse.de>
 <20261213142444.4623-2-fmancera@suse.de>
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
Date: Mon, 14 Dec 2026 14:35:25 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] net: quic: IP_QUIC selects NET_UDP_TUNNEL without depending
  on IPV4
- [Low] ipv6: unnecessary CONFIG_IPV4 dependency on IPV6_ILA and
  IPV6_MROUTE
--

commit 9646b458fe0f2f3102fc434e25acce388f9d036d
Author: Fernando Fernandez Mancera <fmancera@suse.de>

ipv4: introduce CONFIG_IPV4 to decouple the IPv4 stack

This commit introduces the CONFIG_IPV4 Kconfig symbol (defaulting to y) to
begin decoupling the IPv4 stack from core INET, moves IPv4-specific
objects in net/ipv4/Makefile under obj-$(CONFIG_IPV4), and adds IPV4
dependencies to networking features, drivers, and filesystems across the
tree.

[ ... ]

> diff --git a/net/ipv4/Kconfig b/net/ipv4/Kconfig
> index 3545fb0a045b3..f34e31f06c7fc 100644
> --- a/net/ipv4/Kconfig
> +++ b/net/ipv4/Kconfig

[ ... ]

> @@ -315,11 +324,13 @@ config NET_IPVTI
> =20
>  config NET_UDP_TUNNEL
>  	tristate
> +	depends on IPV4
>  	select NET_IP_TUNNEL
>  	default n

[Severity: Medium]
Should IP_QUIC in net/quic/Kconfig also depend on IPV4?

IP_QUIC selects NET_UDP_TUNNEL while only depending on INET and IPV6.
Once CONFIG_IPV4 can be disabled, enabling IP_QUIC with IPV4=3Dn causes
Kconfig unmet direct dependency warnings for NET_UDP_TUNNEL and
NET_IP_TUNNEL.

It also forces ip_tunnel.o and udp_tunnel.o into an IPv4-disabled build
even though net/quic/family.c relies on IPv4 routing and tunnel xmit
helpers such as ip_route_output_flow() and udp_tunnel_xmit_skb().

[ ... ]

> diff --git a/net/ipv6/Kconfig b/net/ipv6/Kconfig
> index c3806c6ac96f9..f83efc1505cc4 100644
> --- a/net/ipv6/Kconfig
> +++ b/net/ipv6/Kconfig

[ ... ]

> @@ -119,6 +123,7 @@ config IPV6_MIP6
> =20
>  config IPV6_ILA
>  	tristate "IPv6: Identifier Locator Addressing (ILA)"
> +	depends on IPV4
>  	depends on NETFILTER
>  	select DST_CACHE
>  	select LWTUNNEL

[ ... ]

> @@ -256,7 +265,7 @@ config IPV6_SUBTREES
> =20
>  config IPV6_MROUTE
>  	bool "IPv6: multicast routing"
> -	depends on IPV6
> +	depends on IPV4 && IPV6
>  	select IP_MROUTE_COMMON
>  	help
>  	  Support for IPv6 multicast forwarding.

[Severity: Low]
Do IPV6_ILA and IPV6_MROUTE need to depend on IPV4?

Neither net/ipv6/ila/* nor net/ipv6/ip6mr.c (with IP_MROUTE_COMMON in
net/ipv4/ipmr_base.c) uses symbols gated by obj-$(CONFIG_IPV4).

Keeping these dependencies prevents IPv6-only (CONFIG_IPV4=3Dn) builds from
enabling IPv6 ILA or IPv6 multicast routing (including
IPV6_MROUTE_MULTIPLE_TABLES and IPV6_PIMSM_V2).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213142444.4623=
-1-fmancera@suse.de?part=3D1
