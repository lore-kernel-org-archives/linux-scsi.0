Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795987596;
	b=Ry41Lovm7QEmFYbuMeU9ZOGG5ryOMaRKilZ2/71ySPpMDrDYEYShz2Op48Ot8e9wFFt4
	 Uxb9V0c1BggJeURsCZ83UHHQ1cG5QndgHY0OSXSa8OB2NSTM4EnLxOQDaI2FXjEZEml6R
	 9vC3ByeOr7D3Wwyaeff9YLeNUBjpbzF5aB0PJv6Nakj5/tHl6+S+nbS1/ZoVQigbb3Rwm
	 HqSg5YtnIo7PSi/LY8xEPWqLm+2VGxdWBlJA/tFWkjR74nauFyS9MylNeVIsPRqHwWWvx
	 w3B/lPHp/UUBGCd7EJ6C3WOrzECmrt9rN+/kVOZuo6THhWcNBTQoXnZ3uOthv5aLB7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795987596;
	h=Received:DKIM-Signature:To:Cc:Subject:From:In-Reply-To:Message-ID:
	 References:Date:MIME-Version:Content-Type;
	bh=9ZeshiWCMc9bxx4iyrvzT5dUg6uknLDLRWpahHzUyXA=;
	b=DMiCdaN1wjncsGi50Cv7vKAyJ9J1mTrlgudAMo+wuhmm2/nZA6B7JUqlh/osDv0IsGj6
	 yqrYZsng9DM3s2YJq9Nox0DtShOUty3ebgTffafOqp2ffewSGYgJHYK5WpDto2M3UL3Iy
	 I/kZ9jsdw0k0bAVaMkbRDGPGricdjgRGDztUWdRlskKgLnFW82mSfmBiYx6hXlMepnYSL
	 ZqWyilHspvfFKL6JqwkkdTnVuQdsNT+OmMDsgvbYM4VkyGxYpiNianzwbMwX4NVEVaMYM
	 MO+T/2vpCrRdmUW2lJKU92SP8B+hhnz9OTiSUMnowPKfE+IJNrIRJW/XyilmtfgwNIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oJW9FZDU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2547A606A31C;
	Sun, 29 Nov 2026 21:26:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oJW9FZDU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 438631F00897;
	Sun, 29 Nov 2026 21:26:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795987595;
	bh=9ZeshiWCMc9bxx4iyrvzT5dUg6uknLDLRWpahHzUyXA=;
	h=To:Cc:Subject:From:In-Reply-To:References:Date;
	b=oJW9FZDUZh6m78rQiPX2hGZdIhrZkqMBGLxASPBNiMyLoQh+0KBKZ5J0GtbivwfT8
	 KwR6JpsYMyzTLs9+PcTixTiMKXCFYqwdWda5rnOll7VLLay/5GOal38ngKtJO5MUjS
	 KkstdrMfrTo2z3cEwxdLxCIQB0rRFHyQ/+0G8NB0Hf2AZbV9aUjqY9Cqtk8nX8EvdW
	 XWlvaWzS7g4CCccNL6ZJnbQ9ztFr3Evc4Nd0eoL8mIV+aqMXwaEvzZsNx0UcZGsn7P
	 KZ7dzB+L95Ofjj4DmFnpEFDri6RZ9w1kFnhETirrSjKQ9AkBH9MdCGKCRZ+6vihOmO
	 ly3w7n+NQN/8g==
To: nayeoni.kim@samsung.com
Cc: linux-scsi@vger.kernel.org,  "Martin K. Petersen" <mkp@kernel.org>,
  Alim Akhtar <alim.akhtar@samsung.com>,  Jorge Ramirez-Ortiz
 <jorge.ramirez@oss.qualcomm.com>,  "James E.J. Bottomley"
 <James.Bottomley@HansenPartnership.com>,  Bean Huo <beanhuo@micron.com>,
  Bart Van Assche <bvanassche@acm.org>,  linux-kernel@vger.kernel.org,
  Stanley Jhu <stanleyjhu@google.com>
Subject: Re: [PATCH] scsi: ufs: rpmb: Return -EIO instead of SCSI result on
 failure
From: "Martin K. Petersen" <mkp@kernel.org>
In-Reply-To: <20261124-b4-ufs-3-rpmb-errno-v1-1-65b54643ca21@samsung.com>
Message-ID: <yq1fqwjib3n.fsf@mail.kernel.org>
References: <20261124-b4-ufs-3-rpmb-errno-v1-1-65b54643ca21@samsung.com>
Date: Sun, 29 Nov 2026 16:26:33 -0500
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


> rpmb_route_frames() is documented to return a negative errno on
> failure, but ufs_sec_submit() returns the value of scsi_execute_cmd()
> as is. When a SECURITY PROTOCOL IN/OUT command fails, that value is a
> positive SCSI result such as SAM_STAT_CHECK_CONDITION or DID_ERROR <<
> 16. ufs_rpmb_route_frames() passes it up and logs it as "ret=%d".
> Since scsi_execute_cmd() sets RQF_QUIET, the sense data is not logged
> anywhere.

Applied to 7.5/scsi-staging, thanks!

-- 
Martin K. Petersen
