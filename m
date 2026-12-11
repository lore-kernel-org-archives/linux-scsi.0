Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006948;
	b=voH4kaOi4unT5asLw4scImsxhFCyFRhLd9n8q0gKDhtedmecMOnPBYtTJcrkLkoh0MYB
	 vhrU9D771d8AAi88929Qb2uPXhho1G+oKj3OXXVES29gmUhZ02mU6GPyrkVw95wj7aO5e
	 kUMphvY6vtSELc1hQv2hDsvroTlZpkve6iSfI1K/YIlEeR8/M+6R4B9CSz9q3jlLVz2g4
	 xGziA0ANjriWPweXd9JASXfg0MRN/MkxahwW+lbt3Tc8DWi8zX3zA5F3GlP4nnZE2t4s2
	 pLBHWPsR8aFraS0eRmXkoZez89cosCGcYLAvM5oWI8id34gDTDgbI5nokMpUAih4J3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006948;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=oAZgkWTGsqP9xwjhSj1gOV4W0UYLd9pgyayRZeyiJtI=;
	b=pcMov8VbT/V+UEsIHosbegrHmUIRAJfT3f1smMeaBUS1g8a61ATQpoAkk+1VU1S8bQMd
	 IbeXQOczF+yhN+z5nyYisVhPnAZrK+UktYztzjYVMblqFyTufj/KonVbuPLCan0aIsRC1
	 f2FQwvoxdhy/GlGPIYh7AOTWp1LGLwUAW3BmeKJDFQsI7i5fpPc5FxeBPFshD1tw6NM0i
	 2h4uBX24YWmiljvjwBBt4UQDh12V+jaBjosyvNLZdxKRtOdqnAgfxyknynTyUYZMXXlzp
	 n5mWbSXl4fDZanJzFkv+D329zHDL93jckTmtHE+2r3jIF0Zi4rblzfW57qGpl7C7aIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=nPde5i1q;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4918B606A31A;
	Fri, 11 Dec 2026 16:35:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4918B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=nPde5i1q
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jmFYv4SXGzlfdf8;
	Fri, 11 Dec 2026 16:35:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1797006944; x=1799598945; bh=oAZgkWTGsqP9xwjhSj1gOV4W
	0UYLd9pgyayRZeyiJtI=; b=nPde5i1qlX1TzsYWiUrnJG1GZTfOaJjUz7Rk1q/S
	ZKJXtTvL+p0DyPQffrojF1yIFNErUPdRFQLAplPiU5frB2ZKhUlMaCkcj0TiDJkU
	aON7zha0LpaiH/81pbxcuOt2p8BA8ysvn8OOwmLXveeaHC8Qw8BHgQvwHf+3zKoq
	XQjmooR37J811nb09mGsdTT8odG66CrP1DtasGE9q5B9sRqf01yZAQJW8WU1yzn8
	pBvt0Ci24ezyr9M4Z/6+097Xno6+K/NdaiD4i0ItTBgUxgHG+0pdzahci2Oq5eXZ
	GlSuKo9rfZWoeUDMXMt8BLMnWwCYQTlmIPv1rJXGzTnJkA==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id 3FhB0gLTJOwp; Fri, 11 Dec 2026 16:35:44 +0000 (UTC)
Received: from [100.80.227.187] (unknown [104.135.182.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jmFYq5B2WzlfhPd;
	Fri, 11 Dec 2026 16:35:43 +0000 (UTC)
Message-ID: <a90df54d-07a5-497e-9b34-0d2975fcb7f7@acm.org>
Date: Fri, 11 Dec 2026 08:35:43 -0800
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
Subject: Re: [PATCH v2] scsi: ufs: Constify struct ufs_hba_variant_ops
To: Christophe JAILLET <christophe.jaillet@wanadoo.fr>,
 Pedro Sousa <pedrom.sousa@synopsys.com>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>,
 Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>,
 Ajay Neeli <ajay.neeli@amd.com>, Alim Akhtar <alim.akhtar@samsung.com>,
 Peter Griffin <peter.griffin@linaro.org>,
 Krzysztof Kozlowski <krzk@kernel.org>,
 Minda Chen <minda.chen@starfivetech.com>
Cc: linux-kernel@vger.kernel.org, kernel-janitors@vger.kernel.org,
 linux-scsi@vger.kernel.org, linux-samsung-soc@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org
References: <490c9f6e5b3838237265d476dbdfe65bf4fdf0d3.1797004524.git.christophe.jaillet@wanadoo.fr>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <490c9f6e5b3838237265d476dbdfe65bf4fdf0d3.1797004524.git.christophe.jaillet@wanadoo.fr>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/11/26 7:55 AM, Christophe JAILLET wrote:
> 'struct ufs_hba_variant_ops' is not modified in these drivers.
> 
> Constifying these structures moves some data to a read-only section, so
> increases overall security, especially when the structure holds some
> function pointers.
Reviewed-by: Bart Van Assche <bvanassche@acm.org>
