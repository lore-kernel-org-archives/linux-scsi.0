Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798625268;
	b=QhKrarTCzpaa/l2gK5syneVQLLUNX4s3wEoKowVCpdvKau65VvqSR7KcoihNroSKzxj3
	 BUI6V9ObZyG4Bxt8SWq62tPlHE9uiizSfPODNOdObRFgZFPUmT7HcjmRF7mO2pZ5JtuBj
	 XptIwYsKCCe3ysJY3r3A05wZnqZ+mgBX74PNCCilpRpN48eJ8WTa3TtJVVLlMDUF7KQcX
	 yQQQ0mFrAuNNYFoGYjAXxR4oGen7mCkFoL2q1WG7eOZk9H9TL5BcrmF5HrSRW9nD5+f7h
	 gaHj+ZvRwSeHz9/8b65KmWXQ0NibXmlN3yMEPk89yEODoqs+sjPkcktD6nm8q4aAbmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798625268;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=9+qDS13eEDZtEVNgJ1OzAN60FetC6Nt5IdkuRqaZuWQ=;
	b=0nIFnIH1XuXw9eA++jymTd2ftblXaX6qAQsrUPGsLda9N9f7zXvy4l82SDVjF6PgmV9Y
	 9PsKEZgvKPOwkI6Tt2Ed7UBtPmjoAaoqsgZiyc0zzohtpwrJdtUEofTsWid4WGypIUsb8
	 zAvhb8puhrXM+XR7TFZYlZ68m5NGENHI/dXlu5lgTWzGRLuA1xgfW6WQ9AP3gr8I9i5dA
	 BmpFFUndT4x+kqWA6HICewLgAbkNM4Scnff51pzVYY1Y5a5ers2TCIApGdLRa9MmfmqmZ
	 A59OLXMRHDeDXzFMgKuMNzfjwVGl9o0SJ3Pu1kLXfOzemxf1P2zLmh4GfDg2XmxTV9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YVQ1ACaZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F7FA606A31F;
	Wed, 30 Dec 2026 10:07:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YVQ1ACaZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9102A1F000DA;
	Wed, 30 Dec 2026 10:07:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798625268;
	bh=9+qDS13eEDZtEVNgJ1OzAN60FetC6Nt5IdkuRqaZuWQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=YVQ1ACaZ0ILaLVw0qM3MBBdDm8Dl9EoHyYWfIEMrqzkAHfbNQda35owSr2FtBQWvr
	 tvTk2YOAcR+g0IcLjz7iScIiUG8t9kIe69BXcu6uwdHCo2BW7NhYWQOlPLly6BdHHs
	 T1rhcrBJ9ANG1Ec3VFOmPHYoqagOHs7groT4+7h/NQ/X2u9bmbG6s7rUjHj0qYB4C5
	 1jSu2FYKPP2VSdEBtfXI4Q8SzLVud37RFMfbEoNiLYw2pQSQN+feTpUJcZ7Kze2izV
	 3o2Cn/P0Ht7k+4f8V3x3bujJw+3mUpsS0eYcNA5bVfJVzLX3bKeUL5KCxIWo38LMmn
	 udI+bnb/lyryg==
Message-ID: <e40f2683-9946-4562-af99-ce253ba2327f@kernel.org>
Date: Wed, 30 Dec 2026 19:07:45 +0900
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
Subject: Re: [PATCH 4/5] scsi: leapraid: Fix structure member comments
To: Dongdong Hao <doubled@leap-io-kernel.com>,
 James.Bottomley@HansenPartnership.com, mkp@kernel.org
Cc: hare@kernel.org, yjzhang@leap-io-kernel.com, kezijie@leap-io-kernel.com,
 baikefan@leap-io-kernel.com, linux-scsi@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261230083443.464248-1-doubled@leap-io-kernel.com>
 <20261230083443.464248-5-doubled@leap-io-kernel.com>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <20261230083443.464248-5-doubled@leap-io-kernel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/30/26 17:34, Dongdong Hao wrote:
> Correct inaccurate structure member descriptions and document
> missing members. Align the order of the member descriptions with
> their corresponding structure definitions.
> 
> These changes were prepared with the assistance of an LLM and
> manually reviewed for accuracy.

This comment is not needed. You own the patch and are responsible for it.

> 
> Signed-off-by: Dongdong Hao <doubled@leap-io-kernel.com>

Reviewed-by: Damien Le Moal <dlemoal@kernel.org>

-- 
Damien Le Moal
Western Digital Research
