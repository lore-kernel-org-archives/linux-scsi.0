Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797305427;
	b=K7QimD6zbxPQ+79qtM9zIkojXv6q1JMUw9bdyWL1CAwkuePe8jXFsVLjGc8ISfepHOwO
	 dPW8nH328+ryNZx8pBuYVuW5mq1mExN90AwrojynthDxMPXfv8gy0gRtWmpEbE8ziXG/W
	 WMnt248fKjALROUoh1/8f8uoDMXkUCqFEn5JoKJLXActseKycheqN+5Wc0hG90KTPy4sW
	 aO9Mk6vvCMViMmjAkBIbMLrJqCbIfyKz8MxIxtWrgY0GXkslaG50YJSg8cFF21NP3D7OM
	 tjXMy7aEJkuCEXEL4z27KEEod3KJSvlz6LJ3wc2fMuQnwF9JGBq2W8a0BS/R8h9hMOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797305427;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=+j2adhQmbB/7C2H9KtnMToKAkGyLs3rEiu6nbgCroG8=;
	b=FUE/l/cd/e1aJYJEQPYJOMXhfoZVOt4OyQrc9lyn0BgP9ZHa4mTQd9M9a5piwe2FCPIL
	 zUWKBgBxp/0/xqHkvnxvOvaOQppxhe6zMmSJIqXfZsbJjePHFSmITMDq8ZOLMLJNyPKLV
	 SwtZyoxSfy9NVqrOLf1Dlv+5M9oxpKCjMqd1YekwuXT0NBDyLl1ZioiNqF+n1A9Prqumi
	 tSeVBYXeJY6nwrIuk5GjmQ90znSzxr6HCHrA5uQI8/VVN3P5kCW/p8hu64sIR94woNNjM
	 gPpoCK6Oxw0QSmSD5nvhDfIyCtNhdvWNaIos3VXVVy63vF6kQELLSfCgJDf09QckH1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=embeddedor.com;
	spf=pass smtp.mailfrom=embeddedor.com;
	dkim=pass header.d=embeddedor.com header.i=@embeddedor.com header.a=rsa-sha256 header.s=default header.b=PMec8NMq;
	arc=none smtp.remote-ip=44.202.169.37
Received: from omta038.useast.a.cloudfilter.net (omta038.useast.a.cloudfilter.net [44.202.169.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 409E3606A31D
	for <linux-scsi@vger.kernel.org>; Tue, 15 Dec 2026 03:30:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 409E3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=embeddedor.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=embeddedor.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=embeddedor.com header.i=@embeddedor.com header.a=rsa-sha256 header.s=default header.b=PMec8NMq
Received: from eig-obgw-5002b.ext.cloudfilter.net ([10.0.29.226])
	by cmsmtp with ESMTPS
	id dE6Vxns2yV16IdJFCxk2ZV; Tue, 15 Dec 2026 03:30:26 +0000
Received: from gator4166.hostgator.com ([108.167.190.91])
	by cmsmtp with ESMTPS
	id dJF9xdRF12M28dJF9x4t1v; Tue, 15 Dec 2026 03:30:23 +0000
X-Authority-Analysis: v=2.4 cv=ff+ty1QF c=1 sm=1 tr=0 ts=6b20b44f
 a=vY9Mjuda9oMEc2E4Cx1x2A==:117 a=vY9Mjuda9oMEc2E4Cx1x2A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=7T7KSl7uo7wA:10 a=VwQbUJbxAAAA:8
 a=1XWaLZrsAAAA:8 a=ChuDVSt-zeX0dhWaCXgA:9 a=QEXdDO2ut3YA:10
 a=2aFnImwKRvkU0tJ3nQRT:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=embeddedor.com; s=default; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=+j2adhQmbB/7C2H9KtnMToKAkGyLs3rEiu6nbgCroG8=; b=PMec8NMqY+eL
	WFjjeV61NjOCpBU/kR3HplXKTV/42fjl9LNXLMsZZ5+MVsqQjd0fhauzuvK2RAQJxEgJ3iuzQMl2i
	Ylso9IiEkqWFlw7+hy2/GqIs2TF+wZ9X+kCU7QajqxkvdxeaUbfmAf2Cd86w3Fiq9Xb4zrOrMK20W
	EhqmF8LPhidT91aLswloZUlg/DzQBX11QBy9aSNa9sfuSxVc2ICrYHPXoVZyOg39HCIAYyGo09Se/
	mQRKDlL6jF5tnKB+37vI013WvhoSxGnsW7Vs6UejBEwJaIGjlaHu2/AZRbHcQ9HbBI8SBASnMj+30
	rJao13D0PDeAldwF5zRziw==;
Received: from [123.109.148.6] (port=35002 helo=[192.168.0.135])
	by gator4166.hostgator.com with esmtpsa  (TLS1.3) tls TLS_AES_128_GCM_SHA256
	(Exim 4.100.3)
	(envelope-from <gustavo@embeddedor.com>)
	id 1xdJF8-00000003PZl-2910;
	Mon, 14 Dec 2026 21:30:22 -0600
Message-ID: <b37673d1-f5ad-4654-b48a-61b665fe5fb8@embeddedor.com>
Date: Tue, 15 Dec 2026 12:30:11 +0900
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] scsi: libfc: Stop subtracting sizeof(struct
 fc_fdmi_attr_entry) from FDMI length
To: Ian Rogers <irogers@google.com>, Hannes Reinecke <hare@suse.de>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>
Cc: "Gustavo A. R. Silva" <gustavoars@kernel.org>,
 linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, linux-hardening@vger.kernel.org
References: <20261214181323.531178-1-irogers@google.com>
 <20261214181323.531178-2-irogers@google.com>
Content-Language: en-US
From: "Gustavo A. R. Silva" <gustavo@embeddedor.com>
In-Reply-To: <20261214181323.531178-2-irogers@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - gator4166.hostgator.com
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - embeddedor.com
X-BWhitelist: no
X-Source-IP: 123.109.148.6
X-Source-L: No
X-Exim-ID: 1xdJF8-00000003PZl-2910
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: ([192.168.0.135]) [123.109.148.6]:35002
X-Source-Auth: gustavo@embeddedor.com
X-Email-Count: 4
X-Org: HG=hgshared;ORG=hostgator;
X-Source-Cap: Z3V6aWRpbmU7Z3V6aWRpbmU7Z2F0b3I0MTY2Lmhvc3RnYXRvci5jb20=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfH+Lr4QMv3hvg8jyTyqbu/4WxtltbgeAKtNWK7sZ08wBrY9veQObWxbvWuMFbxdpxpwJALckS1Z/5xcjbgHckuWXVV08lju7iThFFn+WSYtvL9b198JK
 oznwIY93wdw7He2C9zLQs0B5v8qiv/KQtLlfEikrcaDM7ueNSGO4U1VDZ/dBe1RutMBrg1JVtBkXNWjK9fTrS8Wwwa/AE2IMd9pXZZBziz3b/OFMhvQ2WqtD



On 12/15/26 03:13, Ian Rogers wrote:
> Commit c5b483d5c1a2 ("scsi: libfc: Replace one-element arrays with
> flexible-array members") converted both `struct fc_fdmi_attr_entry::value`
> (`value[1]` -> `value[]`, shrinking `sizeof(struct fc_fdmi_attr_entry)`
> from 5 to 4 bytes) and `struct fs_fdmi_attrs::attr` (`attr[1]` ->
> `attr[]`, removing the pre-commit 5-byte `fc_fdmi_attr_entry` from
> `sizeof(struct fc_fdmi_rhba)` and `sizeof(struct fc_fdmi_rpa)`).
> 
> However, four `len -= sizeof(struct fc_fdmi_attr_entry);` subtractions
> in fc_lport_enter_ms() (fc_lport.c) and fc_ct_ms_fill() (fc_encode.h)
> were left behind, subtracting the post-commit 4-byte entry size from the
> already-exact struct sizes. As a result, every FDMI RHBA and RPA frame
> is under-allocated by 4 bytes, and fc_ct_ms_fill() writes 4 bytes past
> the end of the allocated frame payload.
> 
> Remove the four obsolete subtractions.

Nice catch! :)

> 
> Fixes: c5b483d5c1a2 ("scsi: libfc: Replace one-element arrays with flexible-array members")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ian Rogers <irogers@google.com>

Reviewed-by: Gustavo A. R. Silva <gustavoars@kernel.org>

Thanks
-Gustavo

> ---
> Found by GCC 15.2 (-Wstringop-overflow) on an x86_64 allyesconfig build;
> Gemini helped audit the warning and draft the patch.
> 
> Verified in QEMU (x86_64 + KASAN/UBSAN) via a temporary KUnit harness
> driving fc_lport_enter_ms() + fc_ct_ms_fill() across RHBA/RPA in FDMI v1
> and v2 with 0xAA-poisoned skb tailroom: before the patch, all four cases
> overwrote 4 bytes past skb->tail; after this series, zero bytes past
> skb->tail are touched with zero KASAN/UBSAN errors.
> 
>   drivers/scsi/libfc/fc_encode.h | 2 --
>   drivers/scsi/libfc/fc_lport.c  | 2 --
>   2 files changed, 4 deletions(-)
> 
> diff --git a/drivers/scsi/libfc/fc_encode.h b/drivers/scsi/libfc/fc_encode.h
> index e046091a549a..b87e15622b1e 100644
> --- a/drivers/scsi/libfc/fc_encode.h
> +++ b/drivers/scsi/libfc/fc_encode.h
> @@ -200,7 +200,6 @@ static inline int fc_ct_ms_fill(struct fc_lport *lport,
>   	case FC_FDMI_RHBA:
>   		numattrs = 11;
>   		len = sizeof(struct fc_fdmi_rhba);
> -		len -= sizeof(struct fc_fdmi_attr_entry);
>   		len += (numattrs * FC_FDMI_ATTR_ENTRY_HEADER_LEN);
>   		len += FC_FDMI_HBA_ATTR_NODENAME_LEN;
>   		len += FC_FDMI_HBA_ATTR_MANUFACTURER_LEN;
> @@ -457,7 +456,6 @@ static inline int fc_ct_ms_fill(struct fc_lport *lport,
>   	case FC_FDMI_RPA:
>   		numattrs = 6;
>   		len = sizeof(struct fc_fdmi_rpa);
> -		len -= sizeof(struct fc_fdmi_attr_entry);
>   		len += (numattrs * FC_FDMI_ATTR_ENTRY_HEADER_LEN);
>   		len += FC_FDMI_PORT_ATTR_FC4TYPES_LEN;
>   		len += FC_FDMI_PORT_ATTR_SUPPORTEDSPEED_LEN;
> diff --git a/drivers/scsi/libfc/fc_lport.c b/drivers/scsi/libfc/fc_lport.c
> index 32683ea6953c..9213105a050c 100644
> --- a/drivers/scsi/libfc/fc_lport.c
> +++ b/drivers/scsi/libfc/fc_lport.c
> @@ -1463,7 +1463,6 @@ static void fc_lport_enter_ms(struct fc_lport *lport, enum fc_lport_state state)
>   		/* Number of HBA Attributes */
>   		numattrs = 11;
>   		len = sizeof(struct fc_fdmi_rhba);
> -		len -= sizeof(struct fc_fdmi_attr_entry);
>   
>   		len += FC_FDMI_HBA_ATTR_NODENAME_LEN;
>   		len += FC_FDMI_HBA_ATTR_MANUFACTURER_LEN;
> @@ -1498,7 +1497,6 @@ static void fc_lport_enter_ms(struct fc_lport *lport, enum fc_lport_state state)
>   		/* Number of Port Attributes */
>   		numattrs = 6;
>   		len = sizeof(struct fc_fdmi_rpa);
> -		len -= sizeof(struct fc_fdmi_attr_entry);
>   		len += FC_FDMI_PORT_ATTR_FC4TYPES_LEN;
>   		len += FC_FDMI_PORT_ATTR_SUPPORTEDSPEED_LEN;
>   		len += FC_FDMI_PORT_ATTR_CURRENTPORTSPEED_LEN;

