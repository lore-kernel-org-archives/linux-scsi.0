Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797308047;
	b=ddnCSWjZwZme4cAdaiwqLnP0iwFcV+uopwA+MTdZWXWHwon2lRtWWPLeV0fPSTJeOcEw
	 QnDJVPUrqb8OflWnWC0pgWuYhsJvOSozy/Ur1Ak98LvZbwq4MHLgsWnywyLJDZryumLXT
	 LtxCLNXAwPTMkZ7nMAaJX1IlP/f8B4gVmui8KAUb0Uh+a2BZqPBEefnSre8Rty8XpmXOn
	 LdJx/6/5m1WPoHeNMrtdIlQx9SmOxyBFaH6sR/0y2F9bjpg9dTAKQZ029eDNExW8Bn9hi
	 HPCmAMz8jdJUIYA8a0Vs/na4t9tCfI49rTA7fI55umMKdmq46ou+YwMhCcnbORQXLtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797308047;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=mEAyTCrpWYmxI2g4/hqg0Grp6rD87dTpvHkIUkFh0J4=;
	b=d4KXifu4x+UbMdF/p8skBFVnemkhpQT0Wq3TQsrszlsXFl2zGqF0q+g+ehEHeWNjLWhf
	 mK7hkhElA5c3bNib2g2AgL6bX5DtZh5MgeLWTKIIHqOvP1g2HAn8NHNJmjgQx5DRSKI5F
	 i3u2zuGh6J1qTM/4SuAijYN3iWCwYcFVz/AQd9lzy+Z37ruF7rFEG1TOEeFvBpqUCyaGY
	 jGwV5GqUgD8i78NckBXB0FampZiMzgmMr5axsGq5z8yx+u+MOgb/G3etfmg6NN0BAgabC
	 2OjZ7/aOZBb+m+ceEg78c186C+jQ8M9GvZiUAI+fJcUuMuhaRBTLaCIHPerpMUsG2hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="FKd/kvRf";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3204B606A31D;
	Tue, 15 Dec 2026 04:14:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FKd/kvRf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 12F791F00936;
	Tue, 15 Dec 2026 04:14:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797308046;
	bh=mEAyTCrpWYmxI2g4/hqg0Grp6rD87dTpvHkIUkFh0J4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FKd/kvRfH2f91OFJxa2X223AWY6x/ZOFJdE73os0pK9UkLkivoctBfnuEqU1Yu/jj
	 O5CbhU9gNC5pdzAOmjH4MVgywHSZdBmjU2Kz1VHOEnTgCR+ONGQbP880YC03NopA/u
	 JWOfrZKFBjORcrU+tleIAOponuWxOwTUFKgveQBROWkgBS9HZc+LZDBVEEZeKv3fDI
	 s+ux9wMEUYUuDwsEtrnYNC9ZhTa0QZTX3DkeUi2Rx70ClKYvUh+3Uiy7u0ayv7pVgi
	 N6LLPFsEZtQE3E/O4SKeH8kChfOMx7359FL3aO+/IaQR5QmuGxiSSpM31AYvZvLlg/
	 Jfa29drLi98jw==
From: "Martin K. Petersen (Oracle)" <mkp@kernel.org>
To: Andrew Stellman <bugs@stellman-greene.com>
Cc: "Martin K . Petersen" <mkp@kernel.org>,
	Mike Christie <michael.christie@oracle.com>,
	target-devel@vger.kernel.org,
	linux-scsi@vger.kernel.org
Subject: Re: [PATCH] scsi: target: iscsi: Free dropped Text commands on DataDigest errors
Date: Mon, 14 Dec 2026 23:13:47 -0500
Message-ID: <179730176524.1442515.2550272367017261180.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261129135303.80812-1-bugs@stellman-greene.com>
References: <20261129135303.80812-1-bugs@stellman-greene.com>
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

On Sun, 29 Nov 2026 08:53:03 -0500, Andrew Stellman wrote:

> At ErrorRecoveryLevel 1 and above, iscsit_handle_text_cmd() and
> cxgbit_handle_text_cmd() silently drop a Text Request whose DataDigest
> doesn't match. When the request starts a new exchange (TTT 0xffffffff),
> the receive path has already allocated a command and a session tag for
> it, but the drop path returns without linking the command to the
> connection or freeing it, so each such request leaks the command and
> its tag.
> 
> [...]

Applied to 7.5/scsi-queue, thanks!

[1/1] scsi: target: iscsi: Free dropped Text commands on DataDigest errors
      https://git.kernel.org/mkp/scsi/c/d053ac3df2ee

-- 
Martin K. Petersen
