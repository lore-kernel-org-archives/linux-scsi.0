Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438245;
	b=LjHQ6mH6ut5pMblX95oGSPm06t5ylpPJZFcavT1qjimePLVNa14KbxTSwBRdDAnZoiFU
	 A+tcKXerYDd/VqjfXI/BSxAwRPUcRCD5hwUpDbogJv9gqlSGWHB88KqxiRke51m8kRgHc
	 JHnj8hyRUfRE+W70k6tVZYxrJm3kGRTu40LBmjeso/Vvc2QHDcl47dKyBlPkvCVtQHom8
	 HCJfHeI9SZmCIKjQm74x0ByuFIsCnQam4BG921upymtYoH412Nz4Ba6pqNH904gNt8I6Z
	 FiqOLf3SO8xtUIicWO2L6iINhfQXaF0zZSG3TGWghwfAt9OD2XjYtLZj122zPfo7pdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438245;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=dPQFpUWvBj9e9asAvclramSIRQ7hJYfAaKcsA5qLqDI=;
	b=0gcWPKwp0tH91at4OFESXWo+gSsXn3SjxX5Ea0MLGBPsDdYgt1HZnrJ+lm3fEDb2SZ+m
	 +Dn7lMp5otlVg08cKkDFIJyLgII6vHyHhTYjAooOQi9AZybBi8H0Fk17e/KF9R0pswkwc
	 VcnA7ae3x9b6bTH+RQyRzfnPFR7ywYcbiShGaHA5mHm0YKU2dTMPyfxjF+30ZmT92fPnJ
	 DofdLdclKKPDtinqD2/X/BQxs2TUVUPcBLO3qS4HEL6F+cFM6ny9cg8fGuSd1sHPjJ95B
	 uYalYCk4kZQu+rBo81OHkJHyVbzmM7iGprwTrqnFuAdJ6Tm//rUswIiNUe7kYc1y2ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=Bk0E0OA1;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC9F4606A31D;
	Wed, 16 Dec 2026 16:24:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC9F4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=Bk0E0OA1
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jqK441lKLzlfcq0;
	Wed, 16 Dec 2026 16:24:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1797438242; x=1800030243; bh=dPQFpUWvBj9e9asAvclramSI
	RQ7hJYfAaKcsA5qLqDI=; b=Bk0E0OA1fVgnWXWCAnKZO5POurSlGndFqLsBkZfu
	alveS0Ky3xlm77rtJsn4IXslewF2oKxnc+dsIyf9hsUIqNBZMvIvfmZhM7hQbm3d
	W/fa3PEO+9sbWftl4w4JzjnfysmN+Xx6M1gSX2Uf1NtOwYNEI8Oxc+SYidcEGvMv
	QN12OP+NofSVs6kwwPbX6kyW3Nr8dnlA4m24g5kKSYwEl9st937kPPVNFCl2EpHx
	3HuDtNrgr5Y6niNGAHyZ5T8ZjAjZfoT/OPEpYE4zvZxlNIYAgO+EVPVt5XhnI6N8
	vs8e/blrvQt4LwRcEURsg92LlDZXdsI2wNWb4XadrhLlyg==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id HrxT13Asr0Xx; Wed, 16 Dec 2026 16:24:02 +0000 (UTC)
Received: from [100.71.29.13] (unknown [104.133.198.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jqK420z9Czlgy0Z;
	Wed, 16 Dec 2026 16:24:02 +0000 (UTC)
Message-ID: <412fd279-2618-4abe-92d4-0bcaea772d44@acm.org>
Date: Wed, 16 Dec 2026 08:23:59 -0800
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
Subject: Re: [PATCH] lib: Make LIBMULTIPATH invisible
To: Geert Uytterhoeven <geert@kernel.org>,
 "Martin K . Petersen" <mkp@kernel.org>,
 "James E . J . Bottomley" <James.Bottomley@HansenPartnership.com>,
 John Garry <john.garry@linux.dev>, Hannes Reinecke <hare@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org,
 Geert Uytterhoeven <geert+renesas@glider.be>
References: <1e0a30d0d022221b407e7befd6b27bfdd7735ef1.1797412016.git.geert+renesas@glider.be>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <1e0a30d0d022221b407e7befd6b27bfdd7735ef1.1797412016.git.geert+renesas@glider.be>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/16/26 1:09 AM, Geert Uytterhoeven wrote:
> The multipath block driver library is used by SCSI multipath support.
> It is already auto-enabled when needed, so there is no need to make
> LIBMULTIPATH visible, unless when compile-testing.
Reviewed-by: Bart Van Assche <bvanassche@acm.org>

