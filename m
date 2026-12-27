Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798409270;
	b=4DUSGUFZ6T8ZE7uDMeusnF81kaqEByY2h2D8LO+fXjqPgXrcl+qeBjyPQQX9iNnlsO5o
	 oZj4Pkf742TzNAW8yc/4k2IoQJORfOXnWrwLGp1EWrB/6kwhXO7a6/TXHCxPu17w2ysXx
	 IEbhCGJE9uLTnLDivj9nBMFb2G6UHezxRJNQP4T9uySUWtgvUDFnVsMqPbKd2u+DVCicL
	 5MvkB7w3TFzDF06UUBh2Cu0U+Ht4/t9MHgA0BB1E7NWJcbymE2uvpAQC/nVo/ADFY2+sL
	 ii7mmBoIRtUG2lv77sQknb2oQExgu0g0ALphpSn/KM4Q+ElN7DPzvlHZBpb1yQLhRSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798409270;
	h=Received:DKIM-Signature:To:Cc:Subject:From:In-Reply-To:Message-ID:
	 References:Date:MIME-Version:Content-Type;
	bh=ahBwOvtNR8vE7bq55YZtpyYB2jI7DEtoeCl5P7SBlMw=;
	b=C31ECc8xxP7a+mmD1L5UCh+aycB380E15ColPxORnz1pb4MbRdDKXFPwZd4CLZgf6P5J
	 +COcnFJkvI7l6OfHt4S956kfnIt99rzaef3QQ9hc1kDpBj3m6sjZPeYBx2qMZT4Y5Nb4p
	 Yr2+qcOHnAL/xyZ+zIailAQT8t9tnXzzyiWiBH293LbljkF0qMi4Jh0laBcXk3A+9iWud
	 5u+JfFL7BfC8Gc46rjPnzJ4Fs+AitItthOF/CV6hWTd0+9ZaC9L9u6oTlTe+4lc+mhyOH
	 oSmOTiLMGZL3r6qNGY6PsSSlS+ntUm6k18QgZ4hqcZ6cZ2eDDxMuXN0vHEbVZceE4cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XPMh8UaM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20853606A31F;
	Sun, 27 Dec 2026 22:07:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XPMh8UaM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A578B1F000D9;
	Sun, 27 Dec 2026 22:07:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798409269;
	bh=ahBwOvtNR8vE7bq55YZtpyYB2jI7DEtoeCl5P7SBlMw=;
	h=To:Cc:Subject:From:In-Reply-To:References:Date;
	b=XPMh8UaMvrsttddm6ugywiddhe8zGjeJQbirstTDFtFQKA4ydgZzgyUWM8HUIdGBy
	 /g8ChGqFgotu0bGxaQ8WGzmYYKvYoiaJngeAp576Y2i4/LVTvqiImUMT/5N+OEp0Zd
	 8pP+MNGxf+rwSRtc/cex8ln0e6/jaARp2YKUoGB2byac75v9GzN7imxyiL+OVyQpLH
	 sP0hnFrXAcJ/y8MUq3xxL2h8C8s9G/lXmsECT3Fj/fC0yYzw9Igsy/b3aUs2S9ndIC
	 Xffif9hv/8dRJ+buzyl49j5/p7rXDpbjwxoYOZTICJOWJfVCPFKPeGdnSFFGdlNgj2
	 cIcKmYLu34+gg==
To: Ian Rogers <irogers@google.com>
Cc: Hannes Reinecke <hare@suse.de>,  "James E.J. Bottomley"
 <James.Bottomley@HansenPartnership.com>,  "Martin K. Petersen"
 <mkp@kernel.org>,  "Gustavo A. R. Silva" <gustavoars@kernel.org>,
  linux-scsi@vger.kernel.org,  linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] scsi: libfc: Fix FDMI RHBA/RPA payload length
 calculations
From: "Martin K. Petersen" <mkp@kernel.org>
In-Reply-To: <20261214181323.531178-1-irogers@google.com>
Message-ID: <yq1bj66tm1f.fsf@mail.kernel.org>
References: <20261214181323.531178-1-irogers@google.com>
Date: Sun, 27 Dec 2026 17:07:48 -0500
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain


Ian,

> This 2-patch series fixes two payload length calculation bugs in libfc's
> FDMI RHBA and RPA request encoding:

Applied to 7.5/scsi-staging, thanks!

-- 
Martin K. Petersen
