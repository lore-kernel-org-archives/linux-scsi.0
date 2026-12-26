Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798258408;
	b=VIAH2+GXeQEdYpqG3MWoH1syLCA3V3alOW9IYrBW46KSRWp7dnJOPGfKebJl07X8hUOG
	 tjtVvp9pkUDc4Qt2WeBvc30DQsOExUBHIIBtkOV3spR6pW+CCy76eNiCj8sUaJIqm+vgs
	 ksoiZYOXV+997l6DaMProhAc9Wf3QagrD1QIj1QRs14njv1ii01RUiTkHPqhaBccZGC/2
	 CAHrInrumt3KFEgdG2nA8Ap2KUgfchgPVuAtqbIdD/oUkKd4fPib11p53NUBfpxjX1R8l
	 pkuSl+D7U2KsBDn5CRDNOu9OSvoSk6C0UXAUathp0gZyoGTuAUNnhqynuiMfvQpJZzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798258408;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=mHJuiBe4Q7OxNHAIybbyvR7GpOC4YY4LAjVZ2Cny1rQ=;
	b=PlZnMaaC/zsGq8lO70g+uKKfm+T1kozGPzl3BYVGZ1va+6tp4ACstaxWoc3/X+mfPr/2
	 W9T8gYqiwRlor8nUuuoVsUVAE05p0iyBk14xGDrC+aSlI85cuTeQ6tro5oDuNFlxzNxbM
	 u9GRVaR8XfwQaabYHt4S37A/7RwOMdE2k+moGh8Pkng0ipLOG7jRPh9cnEIfSwQcbqq1W
	 wTU7ef3igYG6gpC5J87ehk6298ExuMQqpJRNMqphmAurjC3SxSiBqm6VOOJpXIVX8lYO7
	 cGejXZQq/nIPuhXq+RXfCWyOB9unj8PigFs4tgxB+Mh0ZWo7n2/A9osP+3svgxnWcHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IJ2Zc85v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7082606A31A;
	Sat, 26 Dec 2026 04:13:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IJ2Zc85v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1715D1F000D9;
	Sat, 26 Dec 2026 04:13:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798258408;
	bh=mHJuiBe4Q7OxNHAIybbyvR7GpOC4YY4LAjVZ2Cny1rQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=IJ2Zc85v0JG1OYUy9bF7ussLP36mZ0lWUM8pMFYcffF26IbnVfYUKpbv3XolYfI9k
	 xpeHGxofHj9I9skh3ctvw8r6+Iux/mPk6FrH2sWGDntH56p5fAmH8d/r7u7q+9B1w9
	 RcjkdaRdBbyOioLd/bA9ReURkfHi8eSGmlImW5crnycEQxsu2rSlYmQuq1wwQ4slQs
	 9v9TrNukVtEtKKsM2H2A/EGKNktKmVhJpnQu7JExSqYmX/iu4e13zXtwp0IiGr5VCw
	 DggjBeOa9YuVnXkH1P6RbJQ7K6A5KnaqbQQk9ljA0FzmqP5L3M9QSl/6UGB5cmq4Rq
	 61WYql9WJ3ARw==
Message-ID: <da78c8aa-acae-4455-acc5-d06ea5cbcb31@kernel.org>
Date: Sat, 26 Dec 2026 13:13:25 +0900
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
Subject: Re: [PATCH] scsi: leapraid: return -ENOMEM when the PHY array
 allocation fails
To: Hezekiah Mogere Joseph Mayaka <hmjm081106@gmail.com>,
 Dongdong Hao <doubled@leap-io-kernel.com>
Cc: "James E . J . Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K . Petersen" <mkp@kernel.org>, Hannes Reinecke <hare@kernel.org>,
 linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261224190911.678592-1-hmjm081106@gmail.com>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <20261224190911.678592-1-hmjm081106@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/25/26 04:09, Hezekiah Mogere Joseph Mayaka wrote:
> leapraid_internal_exp_add() returns -EPERM when allocating the
> expander PHY array fails. Return -ENOMEM instead, which is the error
> for a failed allocation.
> 
> Signed-off-by: Hezekiah Mogere Joseph Mayaka <hmjm081106@gmail.com>

Reviewed-by: Damien Le Moal <dlemoal@kernel.org>

-- 
Damien Le Moal
Western Digital Research
