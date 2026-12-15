Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797308053;
	b=Vvp2Fw2ZSaZTaY+6GVUFE9pZKSXwPP6WwqUAqTfu5ThzH2oBDRZY9kgOKM5QXj3CXXT0
	 JYMIq3WjsZ3xEcoYqdBB32eSqBWH0VBxpLtAX2bweg6hwWOJ6Q9g7H3ka99KNM9ZbKLIh
	 e9uzAPUgNtpgzewrah22jVNDe2OihkwbQCgJi3sI0ThjUsGV4Yj3qYIjUf3IpMaVLPkpU
	 1y8fHf0qUqFkhADjMiMmSgX1Q24WAVwvGuif4gOFzxSDYrJiY4jMFIlXtUV+KefApTluV
	 SUdtWWhe+Pz4ttzXh42qGXfK/T+NaG7FniBZTqf8NaPHkqc1FWKfo9CynuYtjdkl+MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797308053;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=+xforl0dYDaBXfdUcvFR3jVbZITwCHHcp2WAzt3+Zng=;
	b=ucE2gh3P5ziKD5R74rs9jolhLFXnd4U6pSUT2c4RywaTycWRclvkLj2ZpnEF+baE083t
	 OVgcUXDEP0Amx2Pb3gFHgqs4QVv1s1BrXmWnZPHk1dIwe8YdXXbnsoyLvtPBy2AfZx7g9
	 cs4sYam/C6gG1ogJRnl3LpNPJy8zdbUOl7fO496WO/RZGF8uBFYjQwafHi+bQBSdLaCJ/
	 ELa7++hQep/prcetwwGAETlpp/Yy26jv4SFGcOryBI7/oNAK8U9NYCmUcRWZ+oTm36B6T
	 gauV3si9WMj4WhAGi3isEnMcS80JIR9lEnqnJ3NoP/PBcGJsevoKH41VR5Cz6FPkduA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FSYvhNMB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69067606A33D;
	Tue, 15 Dec 2026 04:14:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FSYvhNMB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 707C01F01566;
	Tue, 15 Dec 2026 04:14:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797308053;
	bh=+xforl0dYDaBXfdUcvFR3jVbZITwCHHcp2WAzt3+Zng=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FSYvhNMBrYpmjIIFwSlv6t1OhljfLPuaL4/GN1vaH1qPu2vINo8rUDU32RMZqZEkO
	 ieJkRgZcfaqykQ0lIC9uYYUQiXWQz30MJ+rAlyNSEbGQ0rY3NQipn1EzFIh3V1QtAF
	 zp44ZDqROsZEldo0TiHvumgrBIhM7gy+/dBWF3wcifqPl673SFmx0AqiolEJqH1Njg
	 uvVTgqgBV3/PbVtoOnjuI1Shz2jmzXZ8W5XyBjcrfIGqZ4aW/QEORDo9UfvprTeKYa
	 VZ+fuKmJyC1ni7DuA65LLYJw6j/g64Uy8gCMzt9DkZQnYfY6jlYaiOG26JdDFO5kZz
	 vkkPmKfGUya1A==
From: "Martin K. Petersen (Oracle)" <mkp@kernel.org>
To: Ram Vegesna <ram.vegesna@broadcom.com>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: "Martin K . Petersen" <mkp@kernel.org>,
	linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] scsi: efct: Fix potential use-after-free on RQ setup failure
Date: Mon, 14 Dec 2026 23:13:52 -0500
Message-ID: <179730176512.1442515.7208057845029331566.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261112-88a3a7ff32-scsi-efct@mail.sdu.edu.cn>
References: <20261112-88a3a7ff32-scsi-efct@mail.sdu.edu.cn>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

On Thu, 12 Nov 2026 21:58:59 +0800, Guangshuo Li wrote:

> Receive queues are linked to their completion queues before all tracker
> allocations succeed. On failure, the RQs are freed but CQ teardown still
> walks their list nodes. Publish the RQs only after all allocations succeed.
> 
> This issue was found by our static analysis tool under development.
> 
> 
> [...]

Applied to 7.5/scsi-queue, thanks!

[1/1] scsi: efct: Fix potential use-after-free on RQ setup failure
      https://git.kernel.org/mkp/scsi/c/37dc2aa63d87

-- 
Martin K. Petersen
