Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797307250;
	b=cJCSpCo1SEE1ByJYUtIhBU0imxtO/kBBwHPtJ+/4eWiCXdW2ztC7oJWPDWJSp80o6PLh
	 fivag/IFxtyXMWS/dxpFKLef6ovZfz1Cha7LP2L48TdbCdOtBFvMN7/QHO0yvKQgp6zCV
	 QkZN79aAQQ4YUvnCENXoS9V82pu9XFaIpcS1C3pvhcx0H89N6qpev0VsndVvCvHpJtMIR
	 Ejx7v8DNaRCCi/DT+8nTE7he1McNXPaYrgm50llBTe0cCztSxUCB6JjjDBEBx9xhvqt8V
	 jQd1M4HL/FYs2VxoT2OhseKejwgkrxxPeJ1K/TmFjxYKi1ZHyzQClMwuiIk97YCJK3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797307250;
	h=Received:DKIM-Signature:To:Cc:Subject:From:In-Reply-To:Message-ID:
	 References:Date:MIME-Version:Content-Type;
	bh=5evgHVdN4aJoxiL/pFZ5z0uply87YN32Cl/lPZtsyH4=;
	b=OH2gy3MvvrMiuAbElHBrR3dtgI5P65BY5QmkiXpYuSMJwFvtww1KLXh8kp3vwprpMBjr
	 nJDN5kxq4ApiA8Smx6fo9LqEIVNTr/Dv0LuemxX+BOkS3Nq8hVan3JLwysX6BNjzDF5h3
	 EXe0ShSprHEIP3xPy2L3Qt+VetJNOZZLA6cKGg184T41eywRv17fGvR/XC8SK+hXKkBJe
	 x6hxR2Odur/lcQbNySpSp64OA728ZcxQLLOOQ8fFVEDCYmAz+F2aYvVdKoHfI8d/JbZCo
	 MvV+SxF8c6oOa6ozST5zGvHoU8DQq9LAZGHncIySc/IUFowo+cfZpifsPRBN2W6ACJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bVqf1D8f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66005606A31D;
	Tue, 15 Dec 2026 04:00:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bVqf1D8f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 777A41F00936;
	Tue, 15 Dec 2026 04:00:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797307249;
	bh=5evgHVdN4aJoxiL/pFZ5z0uply87YN32Cl/lPZtsyH4=;
	h=To:Cc:Subject:From:In-Reply-To:References:Date;
	b=bVqf1D8fd8Lv9RoXdu3cQWZZceuC7QeSF0uMU/IonC+SJigmo5B7JREQGBB4ZJ8mm
	 ZKuUzt8BsztHhprBgsnRZrgO54R/pApTsy7XLgladiyL4coQAoV6xBEU7zh15DvQUb
	 rZo5St+EwtEz7gjvbnqv4eiuTnSN+KkhvoQGHjDb3Mbr0tJWokUhp0GvHQFIg+SoxC
	 m0dauDqClRm5QWHUN2BceUaopziTNbHO72FgqLpJ9qGlqqz/uF1gYj2NVO5f4GnlOm
	 EXwzTzfH3ecggC4Lau1vLLA9Ux6CU0S61lj7v0ipScDt435HKLKyzmFzrcrxdoUiNh
	 UStnysigrQbVw==
To: Ian Rogers <irogers@google.com>
Cc: Bradley Grove <linuxdrivers@attotech.com>,  "James E.J. Bottomley"
 <James.Bottomley@HansenPartnership.com>,  "Martin K. Petersen"
 <mkp@kernel.org>,  linux-scsi@vger.kernel.org,
  linux-kernel@vger.kernel.org
Subject: Re: [PATCH] scsi: esas2r: Set .owner = THIS_MODULE in esas2r_proc_fops
From: "Martin K. Petersen" <mkp@kernel.org>
In-Reply-To: <20261206172040.3906027-1-irogers@google.com>
Message-ID: <yq1pkv342hn.fsf@mail.kernel.org>
References: <20261206172040.3906027-1-irogers@google.com>
Date: Mon, 14 Dec 2026 23:00:48 -0500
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

> esas2r_info() registers a character device via register_chrdev() with
> esas2r_proc_fops, and esas2r_exit() unregisters it on module unload.
> __register_chrdev() sets cdev->owner = fops->owner, and chrdev_open()
> relies on cdev->owner and fops->owner to prevent the module from being
> unloaded while the character device is open.

Applied to 7.5/scsi-staging, thanks!

-- 
Martin K. Petersen
