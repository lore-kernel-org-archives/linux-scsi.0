Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796522627;
	b=EUAqxmDkvRyf7UIYDyNMh85u7F/8JRI7QfaXR8O92o58Sz6NKxbhncTMCg/Xiw/nV9kK
	 dKGqC70p/e08tsaKJZQqzC/ybuQ8DGzPIUXCl47mdwcrqTCJjWvj4t5FPr6O2vQulQGuI
	 F84OQyPLYx6ORfGcdGTGQSphiRm466/doVSl9AcvdLDAgVlhL1vGKe+KMtNngoP3VpiV3
	 M0yfdaz+mEe5Tc3NGnatgFmDY6xYwyjpsq+cSdN1nv7PbjW39OnbZhQ9eKI+d38AIgphi
	 mXefLtxNvPrh+/4CFHD7Q7Aq0UYqr/4yv4ujcqxSBiNqhdyJxL4Daqa8OZSXXXMMvUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796522627;
	h=Received:DKIM-Signature:To:Cc:Subject:From:In-Reply-To:Message-ID:
	 References:Date:MIME-Version:Content-Type;
	bh=lp7ZTwz50fRXWIcbOkmbVDLiThK+uGpOQaeAZST9WRA=;
	b=Wvo+OVF3gfTjupeZcx/Vg2fiax/yMZeStiCkoRpYXZ1W2y4a+sWvwUir7JF6o4vSyMAC
	 HdUKFI82IrZN9LsHA7C2c47aFhfFHEPUSEJd80MS2l75zXlvHlxzYyXZ+AbIidHjX2bdh
	 ddt8bObp39yLE01dp7qSLIjIXzi7guKqEF6FqrofM5FEqFNJOugyODUuTbE69TU6kKkcI
	 OzFOKqOtQmxxvgmKeDl0zLZXFtrN35GoGr9wKarByEjXSHVLREPhppClHw5N2lQu7+a8E
	 J92Nfg1Y5eM4SvCAemkOioW1WlsX4aRpa+jM2cT+xKHnMDpkKqAQxEdu+ggSDbBR5uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fLKpTEkP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32025606A31F;
	Sun,  6 Dec 2026 02:03:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fLKpTEkP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA8011F0092B;
	Sun,  6 Dec 2026 02:03:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796522627;
	bh=lp7ZTwz50fRXWIcbOkmbVDLiThK+uGpOQaeAZST9WRA=;
	h=To:Cc:Subject:From:In-Reply-To:References:Date;
	b=fLKpTEkPeLskZ9d3ccJXWIWE3uCueryciRBloudJwkviUs59+fVDW9SXWziHUywKL
	 azr87R82PLa1wPxHEB5mzSdelseBi9ZNwpzF7+rcttND1rut8cVC7o8ZzvSJV9Tswx
	 jcQenlA/7Z0cQ1/3MQ0g5gf6NKJUALeDHeNxwAGG6rBg1aJDhWLfZL+Rsgj1oJ0KWS
	 7CyayzZgXQb4hqT5Q7l3SESymwb4hSK/Jcf9pfiKHsp1wBww5/xGdcNzbxtlRZMqTc
	 LLfAbBbUylfPjFWxjnlUPt/HTIgLk7XNq7dAkD/RxDXESTf6vzhP9Rtt+YjitslVO3
	 6ujUzRTaPjRBQ==
To: davemarq@linux.ibm.com
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>,  Michael Ellerman
 <mpe@ellerman.id.au>,  Nicholas Piggin <npiggin@gmail.com>,  "Christophe
 Leroy (CS GROUP)" <chleroy@kernel.org>,  "James E.J. Bottomley"
 <James.Bottomley@HansenPartnership.com>,  "Martin K. Petersen"
 <mkp@kernel.org>,  Tyrel Datwyler <tyreld@linux.ibm.com>,  Brian King
 <brking@linux.vnet.ibm.com>,  Brian King <brking@linux.ibm.com>,
  linux-scsi@vger.kernel.org,  linuxppc-dev@lists.ozlabs.org,
  linux-kernel@vger.kernel.org
Subject: Re: [PATCH v21 00/13] scsi: ibmvfc: make ibmvfc support FPIN messages
From: "Martin K. Petersen" <mkp@kernel.org>
In-Reply-To: <20261202-ibmvfc-fpin-support-v21-0-f678de2c7bb4@linux.ibm.com>
Message-ID: <yq1a4mjdv2j.fsf@mail.kernel.org>
References: <20261202-ibmvfc-fpin-support-v21-0-f678de2c7bb4@linux.ibm.com>
Date: Sat, 05 Dec 2026 21:03:45 -0500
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


Dave,

> This patch series adds FPIN (fabric performance impact notification)
> support to the ibmvfc (IBM Virtual Fibre Channel) driver. This comes
> in three flavors:

Applied to 7.5/scsi-staging, thanks!

-- 
Martin K. Petersen
