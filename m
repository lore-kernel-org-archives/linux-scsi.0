Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797304702;
	b=1FPitr/EvZRJVii32JBXhzDfecjoK2IRoKl8RBgRGpKLcv2UNJ1MMx01wXB2L4zOF1rV
	 2xTszmOBDCOuvI5i7BfnvIxbZfwq66XFJgf0Jovx36mzJK1usH+OniB4DmOy6/nvaztfO
	 Tu5mzWAKyUWCzJ/sVsMCkRW7F5ejtAldAHo9WSq4kK3YyZR4reXu41HdJM+FY+OLbPdxv
	 vhGVp3NEyp8IC0CiJaAX0FNrl+FatZoo0yzCqG2XSnzMxrfquRPXZsXXIAiELvetJuVQ9
	 VTs7EAYsGxparLN4JO91LwwjMfInKrbq2gXcQpYemtG83fgNPI5xfLflu8l7M9jYAhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797304702;
	h=Received:DKIM-Signature:To:Cc:Subject:From:In-Reply-To:Message-ID:
	 References:Date:MIME-Version:Content-Type;
	bh=Szg5LBrvhtHmIJmW9/CKLqm4vKSj8uNWLTgJbkQO/zA=;
	b=YFOS/zwGkthlPAsiTf0+RknWK+RNkUs8SY6xSM6VSo+KiFFtZbz4XXoFBqAkEh0RMl2O
	 Psn5JpVuIFYQqw7qBQWcJJQ8Te+afXBnApVOaCQYPEN1u+nnW2aBO97/tUtyO0+JtpOnr
	 uSV1P5xiDLsfoPuJZXzUEMWcaBxVu6NMQ0aYNGTxclNQpbWsXYHNlhyxa/DN8kvFvdOfO
	 ca/cWG5kFctd2WPaE/+W9cuUcEUH2oObl5ucAfTsQEoBB8pcfqOVTQhlIDwZK/4k8XQF3
	 T+D4mklPdOxEX7+9OIANNy18slSljaPvteP3dPqJQMlZFOiM4HybRlFoXnrgy8vVm9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jzf74ope;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EAA4606A324;
	Tue, 15 Dec 2026 03:18:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jzf74ope
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 532DE1F00936;
	Tue, 15 Dec 2026 03:18:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797304701;
	bh=Szg5LBrvhtHmIJmW9/CKLqm4vKSj8uNWLTgJbkQO/zA=;
	h=To:Cc:Subject:From:In-Reply-To:References:Date;
	b=Jzf74operoSlPovZDsg9N+pEar3dTI2+rA/pYB+HF79Kodd5BcM8a7HvLbRkeSxD5
	 HTlZMgb/hGHBLEHQvImStkC17o8slLTWBvj8N/7OaXECqoYZDz8CVptWcH1u66E7PT
	 Fij7kEtFiz6SbDcjnzhI5Uh/i4fFeISveXYAhut4EyuQDslCQ4H1oi0WnCV3mto3JT
	 rLO2JiBLkHmO4LfuAUxv1mhA9shSXNntQEK8HT0nVrX4DYF2W2bjMXbc2ge4+QUa/o
	 OMJxi2QdyJjj9x83F3BoV9MbpGEkjvrcnMQdEdeF34v2OD0rRMDxdJShxHJDaDXNht
	 zsV8/gSk3OUCA==
To: Yadu M G <yadu.mg@oss.qualcomm.com>
Cc: Manivannan Sadhasivam <mani@kernel.org>,  Alim Akhtar
 <alim.akhtar@samsung.com>,  Bart Van Assche <bvanassche@acm.org>,  Bean
 Huo <beanhuo@micron.com>,  Stanley Jhu <stanleyjhu@google.com>,  Rob
 Herring <robh@kernel.org>,  Krzysztof Kozlowski <krzk+dt@kernel.org>,
  Conor Dooley <conor+dt@kernel.org>,  Kumar Dwivedi
 <ram.dwivedi@oss.qualcomm.com>,  linux-arm-msm@vger.kernel.org,
  linux-scsi@vger.kernel.org,  devicetree@vger.kernel.org,  Bartosz
 Golaszewski <brgl@kernel.org>
Subject: Re: [PATCH v4] scsi: ufs: dt-bindings: Add compatible for Seca
 SA8787P UFS Host Controller
From: "Martin K. Petersen" <mkp@kernel.org>
In-Reply-To: <89ff7849fac80d644e36c8df4f3da3c5e79069f7.1796993526.git.yadu.mg@oss.qualcomm.com>
Message-ID: <yq1bj6n6xl5.fsf@mail.kernel.org>
References: <89ff7849fac80d644e36c8df4f3da3c5e79069f7.1796993526.git.yadu.mg@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 22:18:20 -0500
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


Yadu,

> Document the UFS host controller on the Qualcomm Seca SA8787P SoC,
> where it is managed by firmware over SCMI and is compatible with the
> SA8255P controller.

Applied to 7.5/scsi-staging, thanks!

-- 
Martin K. Petersen
