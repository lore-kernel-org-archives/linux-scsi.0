Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527642;
	b=kiHWoAcQNTOhAknjQMrmKZLXurQQ0AEhbmaG8+EcKFwlrgUDuyAQ7MCSurbB0I02D7MX
	 OLvEDdjTwBDzTthEJLBqoZ4Pa5e6ovTeuyoeggotQ8VXvXmhTnAjOPCRxrWETme+gruyy
	 VebddMc/tmRVFFwkH3/PmKtlnVZECA+EgEsis9N59N+2LXzCraFkImbDMs7pvOxcr4cXx
	 0kS1mgX187pCEk0RiGxMv9sUX9hbdKl9Gv+y+3nYxirAAzd91VWfQsqkg2Mr6Zrmgcv7y
	 ddPObaffe/bS56vLrNWr7XprjXvqk2grA+Ibl1rDmhA3Xx++IWsCbcpzYsEGw9DpkRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527642;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=9s3JEW5DDrZ9D9AZ5uSVWU9At3QiNFwylXs5crOAyWo=;
	b=IPWbl+leD/w6apqAm0wsSKOwqfRJ4V/YvahnmUCDrGI+56ci02N6zBoGvgFlFS0QFfs/
	 YPwSaERTsjuJsoTAV8iSZ2KTBl7D1HBYz3HXlePJFt1ZDT9yljqzu90pjlzzzIJF6W9No
	 NcBDyNy1Y3s64VukJF3wocjwYjtIhY2/EY3yAeuKzp4eIDvagv6GESA5ku00Jz15x8iFc
	 PXiw5bvLZdSQmH1c5OE67QMtvFWJLYZZjS6Qkl6mfaAUmYINwCA121MICV0GeGm6A1Hfl
	 VdxIY3lqCouuTePgq3xOdrBmlE9qztv6ySVlZ09O1SdGX2XLOpRRvzfCyiEAjPDRPSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=rE7irGco;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77677606A68F;
	Thu, 17 Dec 2026 17:14:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77677606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=rE7irGco
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jqy7F6D9dzlfvq0;
	Thu, 17 Dec 2026 17:14:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1797527640; x=1800119641; bh=9s3JEW5DDrZ9D9AZ5uSVWU9A
	t3QiNFwylXs5crOAyWo=; b=rE7irGcoxKlQwT/95GTgvinZYAaOmVCCkz8JC+VN
	cVBSQRdzdjjB145IinkVFjWwNCGokPqTEuRqHuPViPh/gDH0wTXenN6nGRYX0Tjd
	UP0NQ8fRjACnbGppivFseMd78n3/JwYOgqRhbJvItEDMbZN7oA0ydRv5NVEu1F0R
	21+ZdpFdyrW1NISNPKSn4NArpZRPYOc/3apYm65tulXlHr0dgBe2AlidWSBvv+7H
	oZJpbG6ofEiSUYw/8LEvHQMHYhyZBV45x/Imbeo9jyFY8B3l1giJYwZ399D+3KVJ
	xhQC1Qp593Vty4KXke8RBtYKoFgk03yxX+Cy/clG3kIkfg==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id 4i9Bzcya0ahy; Thu, 17 Dec 2026 17:14:00 +0000 (UTC)
Received: from [IPV6:2a00:79e0:2ed2:d:1926:44f4:594:6e36] (unknown [104.135.182.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jqy7C6T9czlfvpy;
	Thu, 17 Dec 2026 17:13:59 +0000 (UTC)
Message-ID: <75d0061f-1d21-4c22-bd0b-941cb3219be5@acm.org>
Date: Thu, 17 Dec 2026 09:13:59 -0800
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
Subject: Re: [PATCH v3 0/2] scsi: avoid an RCU barrier on every SCSI host
 release
To: Qiliang Yuan <qiliang.yuan@linux.dev>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261215-feat-scsi-host-release-barrier-v3-0-f25d7211b71e@linux.dev>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261215-feat-scsi-host-release-barrier-v3-0-f25d7211b71e@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/15/26 5:58 PM, Qiliang Yuan wrote:
> Releasing a SCSI host waits for an RCU barrier, even though only hosts
> that ran error handling have a callback to wait for. This makes every
> host removal slower, for example an iSCSI logout or a virtio-scsi
> unplug.
> 
> Patch 1 makes scsi_debug free its error injection entries with
> kfree_rcu(), so that its module exit no longer relies on the host
> release barrier. Patch 2 calls rcu_barrier() only for hosts that queued
> an error handling callback.
> 
> Removing one scsi_debug host gets 31% faster and removing sixteen
> hosts in one write 33% faster.
For the series:

Reviewed-by: Bart Van Assche <bvanassche@acm.org>

Thanks!

Bart.
