Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796534470;
	b=j3v+Ml1gQ1W+JsIHx5JRJDHx6pQUAxYyTXM4a+I6JGzozOWbOKc2nX2FlyoHAFrJ/s7y
	 bF+JRDJVIAgo1ayo03LqoXaKMFcKwq0m9pYpaS21Rx5hmavB4eUWZzVrnhiWf/X8mjrPL
	 rxuUcLk9AsrSorevwRspE2vAp7ycjY2hPSRV6zMsD86nam1DB5OXl/myE/7xS4fcz6AYz
	 X1lSlV39Hm5bSBS9DPt8anakRroiQzyoQtO66OWdctQEKdkrAJMjU72GRwqJ3GU2fXZap
	 kF/twO5YJiwo9r6hbjUPwLWZuJo2pLsucTcuv0KZbTuWTKh2QgiMu9JmOfrfozCeIPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796534470;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=7QB25ijklwAZ72RoFevlWIhfIxtvQ22XR3+NYU7c1NY=;
	b=R8RMeGnRxRqZ+eXRMJdxlKAr/gQ+m8juc5Q8stbqZOShBOBrq9pkCzWyMzzNAiDCtpFa
	 x4rSOALTTgBLfnZkLSjLy6NYb4FC1WX5b1zRzdoIO0AUZe0sCxHeVYRknkStgBtR+tv/e
	 l5P3ABpe311DK/6KSUn73hKwLT9K7HD6gkDHRhChjl76u5saXdLPLHxYlm0n+lZw/wj4+
	 OLDXDFEyZHDhCKt7tt+qBOKNYAL0BlEUbxpQpQKV9oQ/5YRkaR0SnstH++mMfmuzeiuiU
	 tyg7J5a+7mAZiLvQWyie4P8Xc7tOGOS8oCQYIqDocF40PmmHJ5w44whNRcya3vVGB/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="G+WmAv0/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0AD4606A31F;
	Sun,  6 Dec 2026 05:21:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G+WmAv0/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB6A21F0092B;
	Sun,  6 Dec 2026 05:21:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796534470;
	bh=7QB25ijklwAZ72RoFevlWIhfIxtvQ22XR3+NYU7c1NY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=G+WmAv0/GlRs0YIcc7ZeuiGlKjm8MI9XrEvUK+4iu9abln8cXTAfnbdgQqzi1u9BF
	 87U1D7IKBB/7l/dPBhlSScWGo8SdoD4CJ9uJFIPhQLbwSPXZK/QXTf3C7l72dNm2ik
	 Eu7+65q1BRzsjc+gM9obkQO1TuGP1FWlf32hzWT+9/3/oDaAsAHCBU68i8ZR3JD100
	 Ow752GfBR6Fsl37sYjBU2B5As1KhdEGgaFPwp2dGMwB/j54YSlfaJq3JzIKLMcqxxL
	 K9YIIdSarUQ+hFZw45zqMl+t7vu51LfZPuNwarUZutpqjRRn02CaC9NTOmv0tdted2
	 b+/Ral/vrkAEA==
From: "Martin K. Petersen (Oracle)" <mkp@kernel.org>
To: Nilesh Javali <njavali@marvell.com>,
	GR-QLogic-Storage-Upstream@marvell.com,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	Finn Thain <fthain@linux-m68k.org>
Cc: "Martin K . Petersen" <mkp@kernel.org>,
	Gustavo Silva <gustavoars@kernel.org>,
	Tony Battersby <tonyb@cybernetics.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	linux-m68k@lists.linux-m68k.org,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] scsi: qla2xxx: Rework BUILD_BUG_ON() assertion
Date: Sun,  6 Dec 2026 00:21:03 -0500
Message-ID: <179598199052.702944.14016446085097778716.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <4808a5dc1a71528ffa3360868561009744277450.1791502886.git.fthain@linux-m68k.org>
References: <4808a5dc1a71528ffa3360868561009744277450.1791502886.git.fthain@linux-m68k.org>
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

On Fri, 09 Oct 2026 10:41:26 +1100, Finn Thain wrote:

> The LKP bot reported a build failure with CONFIG_COLDFIRE=y together with
> CONFIG_SCSI_QLA_FC=y. The failure is caused by BUILD_BUG_ON() but there's
> no valid reason for it -- the assertion in qlt_queue_unknown_atio() is
> simply checking the wrong thing.
> 
> That function uses kzalloc() to obtain memory for the following struct,
> plus some extra bytes at the end.
> 
> [...]

Applied to 7.5/scsi-queue, thanks!

[1/1] scsi: qla2xxx: Rework BUILD_BUG_ON() assertion
      https://git.kernel.org/mkp/scsi/c/36528e6e1933

-- 
Martin K. Petersen
