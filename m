Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.30.148.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798465984;
	b=ZbOyV+oSnSmEnhbbNSFEsuSZpoQRj53N9M4w3IatTRbqUu43SnVJnIu9rybC8xIqImWs
	 mFOKPpBlZkYexmgFd68IhrtZgMukcBugMAH0qnCnCSiCD711jfi3L8acXJTre8mUrWdih
	 duhzluf1oAQeUxvC8jVz2C5O1J/InjRNKPQa4hDNNQvNR05qmmxxOnC4zRnMutC/kuoE6
	 9Ws1B1rjZM0tjxPDIGbeiFMZO9p4hB2XNARmDymN6a3rom8icz1KNFe0aV7wOBunG/xFL
	 qMUtgcZTd/hT+BQi9/JZPfj+xTAyIqGlif4Rq6ePqzr0rHf3bVhOdarzSTDah9BA88Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798465984;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:In-Reply-To:References:Date:
	 Mime-Version:From:To:Cc:Subject:Content-Type:X-MAIL:X-TLS:
	 X-ENVELOPE-SENDER:X-SOURCE-IP:X-CLEAN:X-Fangmail-Anti-Spam-Filtered:
	 X-Fangmail-MID-QID;
	bh=LdNQ2mgpoZ3shJzwO9r0JiYSpjC+SnT75mEUaJe2O+E=;
	b=T9uWRtA0izXueWoxN6pedmccRvXHNUjFaoGqIFHCbhk2/MYM7IyDqrhRmVrcF/JTKYd4
	 RRVRHzzFyYPH84syDw/VZztOMxOAl8rNMN1gueel9A1uJUIjzxLPPWoZCjeRs/uoEjnH0
	 tdAu3Al2EgMAS2SMpDYaKERiecUs0tWcALtLUJAVhM+nOHV0+b4qbWeC1HcG9jkI2nVGA
	 dgFynRIiTa5n08EBNAGIz9BXw2T3iTwJQpWa80WdFDtZO4kz0R+b5O/3Ef3trcbgJVA+/
	 rmkKKFwi19uL6u5l4v7MLSis/hWomBNAhPFl4i0/fixUHltu8SYHou6mLUMRy8hjvFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=40Wn3eF3;
	arc=none smtp.remote-ip=160.30.148.34
Received: from mxhk.zte.com.cn (mxhk.zte.com.cn [160.30.148.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E312606A31F;
	Mon, 28 Dec 2026 13:53:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E312606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=40Wn3eF3
Received: from mxct.zte.com.cn (unknown [192.168.251.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jyd8F42yvz4yjjM;
	Mon, 28 Dec 2026 21:53:01 +0800 (CST)
Received: from mse-fl1.zte.com.cn (unknown [10.5.228.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxct.zte.com.cn (FangMail) with ESMTPS id 4jyd865KDZz5B7RB;
	Mon, 28 Dec 2026 21:52:54 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1798465974;
	bh=1Kt+CGQuXqrvymzI8NeON8XTW3SFhbLlHF/ZpbWkSzM=;
	h=In-Reply-To:References:Date:From:To:Cc:Subject;
	b=40Wn3eF33UAVzEXR4PssiqFf6c2C/nRoMSYiQVZv4akRCJWgFKfobOR8A5tpk8HZd
	 LBywCaKNHAbqAevX5sKfE0kRm+5n9toxOY9y8lzaV1In7pggWfcaHIbq0QX/D15mck
	 Klmrr2ZMi1aBaKMGjIk/ZyN27lXIujquF/bjK/VaPJWFx/FkHm9pVqbQ7c+PC2ooR2
	 vL8F8jIIofUXhhtYOBoo5RuEEF5fPpwS8XjiZtNVuJlB3SOyp886io7vAHSVHQVBda
	 ZlpAdPhpszrrtQY85zzfTorJ370rJABJ+7DDJzrySvovCXsXgFqN1b52Z687ILD8Du
	 bMlUPjSFbMDvQ==
Received: from xaxapp02.zte.com.cn ([10.88.97.241])
	by mse-fl1.zte.com.cn with SMTP id 6BSDqk6c028915;
	Mon, 28 Dec 2026 21:52:46 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp01[null])
	by mapi (Zmail) with MAPI id mid32;
	Mon, 28 Dec 2026 21:52:48 +0800 (CST)
X-Zmail-TransId: 2af96b3269b007a-20af5
X-Mailer: Zmail v1.0
Message-ID: <202612282152484897Gb6hr-e8h7jbdxPZw0xW@zte.com.cn>
In-Reply-To: <sashiko-outbox-290456@kernel.org>
References: 20261228210945920wcnXS_d-BUw357PA33c9l@zte.com.cn,sashiko-outbox-290456@kernel.org
Date: Mon, 28 Dec 2026 21:52:48 +0800 (CST)
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
From: <shao.mingyin@zte.com.cn>
To: <sashiko-bot@kernel.org>
Cc: <linux-scsi@vger.kernel.org>, <target-devel@vger.kernel.org>
Subject: =?UTF-8?B?UmU6IFtQQVRDSF0gc2NzaTogdGFyZ2V0OiBjb3JlOiByZXBvcnQgdW5pdCBhdHRlbnRpb24gaW4gbm9uLWNsZWFyIG1vZGU=?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl1.zte.com.cn 6BSDqk6c028915
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 192.168.251.13 unknown Mon, 28 Dec 2026 21:53:01 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B3269BD.001/4jyd8F42yvz4yjjM

Agreed.  The initial import returned void and never checked head;
325c1e8b248e introduced the return value and BUSY behavior.  I'll update
the Fixes tag to 325c1e8b248e in v2; no code changes.

Thanks,
Shao
