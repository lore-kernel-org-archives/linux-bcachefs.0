Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.83.223.36
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275968;
	b=BcqO2iecm7LssWxKtLwwvg63LFLBMgZq2ESqusrFr4qWDwn+vm9S3mNbpAmo91IDzRKz
	 KqQp7uvvNK7/NNa6fZgDqtbrg/wZSzOvjD4ckcdT1IHQVYTvrpj1Y4d4gW0RtqKoTbycc
	 4VYCe6dCSpovMJ0j6qanwbmndonkgrjl4yEHn0Yz9gGWk7SDsiRPzOJ75nElEcZvqFJqm
	 LvBo9pMpku46Zl4vPBYjK/HCV/UxHckah+e+T2bF5WnT1IL6i9aTcjxy0F9EqM0qO7eiu
	 cNmpvZT2MTDR4kfLw9t7sorNGYRwP9anaPdgEXsHDfIFrtTAU05lYp5NFAZJIkku/rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275968;
	h=DMARC-Filter:X-Sender-Id:Received:Received:X-Sender-Id:X-MC-Relay:
	 X-MailChannels-SenderId:X-MailChannels-Auth-Id:X-Ski-Grain:
	 X-MC-Loop-Signature:X-MC-Ingress-Time:Received:X-Hostinger-Mail-Ref:
	 X-Hostinger-Mail-Id:Received:DKIM-Signature:X-AuthUser:X-CM-Envelope:
	 X-CM-Analysis:Received:Date:From:To:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=ukFsGXe1knzPiG+jwu8jcH1pycFdSXnwqfP1d9a3cmg=;
	b=SdcNlpIwCbyhvzVFlU9S5JD7pLfSnc2oyPvACNCJgZXPAgSZZh095aZQkSjszk/RLVQt
	 TBwtei3u9XTWszaCVmOfO5rJqAGCaTEH6nvRaq2nO5AVfMaQLBDoLov4u/7R6WgATws0N
	 8A7nHK0LW29O4oqp/b+moC6uY9h1E9mT8KdIMEI2K+WUNqKLzzRishYW2PBFdaY/1E8F2
	 el+73X3ZVLuq3j4ASvXW2GMPahbSv1nJugIElp5JZ9oAeE14QcSLLx0P7oyOYghI6A084
	 i6ib5kZCLiJTiZGYWxdLSp8sjQ+rVKVVzbcARlKKY7Mz0bna7Idak8vjNX/9tAC8hdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=getlinks.agency;
	spf=pass smtp.mailfrom=getlinks.agency;
	dkim=pass header.d=getlinks.agency header.i=@getlinks.agency header.a=rsa-sha256 header.s=hostingermail-a header.b=U5zBRWtz;
	arc=none smtp.remote-ip=23.83.223.36
Received: from cichlid.cherry.relay.mailchannels.net (cichlid.cherry.relay.mailchannels.net [23.83.223.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EBFC606A31D
	for <linux-bcachefs@vger.kernel.org>; Mon, 14 Dec 2026 19:19:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EBFC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=getlinks.agency
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=getlinks.agency
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=getlinks.agency header.i=@getlinks.agency header.a=rsa-sha256 header.s=hostingermail-a header.b=U5zBRWtz
X-Sender-Id: hostingeremail|x-authuser|adrian@getlinks.agency
Received: from relay.mailchannels.net (localhost [127.0.0.1])
	by relay.mailchannels.net (Postfix) with ESMTP id 8A28B62A25
	for <linux-bcachefs@vger.kernel.org>; Mon, 14 Dec 2026 19:19:21 +0000 (UTC)
Received: from fir4.relay.mail.hostinger.com (100-100-11-211.trex-nlb.outbound.svc.cluster.local [100.100.11.211])
	(Authenticated sender: hostingeremail)
	by relay.mailchannels.net (Postfix) with ESMTPA id E5DA661B95
	for <linux-bcachefs@vger.kernel.org>; Mon, 14 Dec 2026 19:19:20 +0000 (UTC)
X-Sender-Id: hostingeremail|x-authuser|adrian@getlinks.agency
X-MC-Relay: Bad
X-MailChannels-SenderId: hostingeremail|x-authuser|adrian@getlinks.agency
X-MailChannels-Auth-Id: hostingeremail
X-Ski-Grain: 09178fa2086bd727_1797275961471_3028771217
X-MC-Loop-Signature: 1797275961471:2272895649
X-MC-Ingress-Time: 1797275961471
Received: from fir4.relay.mail.hostinger.com (fir4.relay.mail.hostinger.com
 [148.222.54.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384)
	by 100.100.11.211 (trex/8.0.2);
	Mon, 14 Dec 2026 19:19:21 +0000
X-Hostinger-Mail-Ref: eyJfQF8iOiJcXF8vIiwicmVjaXBpZW50IjoibGludXgtYmNhY2hlZnNAdmdlci5rZXJuZWwub3J
	nIiwidGVuYW50IjoiYWRyaWFuPWdldGxpbmtzLmFnZW5jeSIsInhfY3VzdG9tZXIiOiJhZHJpYW
	5AZ2V0bGlua3MuYWdlbmN5In0=
X-Hostinger-Mail-Id: 175fb189f7f311f18012bc241112342b
Received: from smtp.hostinger.com (157.173.214.74)
  by smtp.hostinger.com (KumoMTA ::ffff:127.0.0.1) 
  with ESMTPSA (TLSv1_3:TLS13_AES_256_GCM_SHA384)  id 175fb189f7f311f18012bc241112342b for <linux-bcachefs@vger.kernel.org>;
  Mon, 14 Dec 2026 19:18:06 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=getlinks.agency;
	s=hostingermail-a; t=1797275886;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=ukFsGXe1knzPiG+jwu8jcH1pycFdSXnwqfP1d9a3cmg=;
	b=U5zBRWtzjoghur8ZPufqWMAf+wCyhjymXUgnKKhZz736/GCVj50VoX+OGCwzITIz6fycTL
	uunIyIfW3Hy1Kgo1EgN1qPw3vq+rrR6vspFwnPkQomQaGKJqyaDvZVQYed/dtyOPHbotcS
	ZqSVKiTc6nIOEXeveNlNlvZSfwGj1dXRf7F51SrSzvFAYCw54MeYYBwfiA2mbA0+PCMcqv
	cm+wKCfmGC+OBFR65R63hmZi2csHUM+pdht0IExjOZ5I7Updi7T7uL8yUjOjOtSxbipGdA
	8WjvIeT6T5+6eNDOt/EL4yStfDA9iog5WM5lGPNlBCd9WoghOda7qbN2UpkM2A==
X-AuthUser: adrian@getlinks.agency
X-CM-Envelope: MS4xfM1Ulyzb7DmxWqL9M9Q72Jw+BdVBG/i3pE20HIzwsDAuw+zNddFdHKyS/kjLSt7LvFz1g7SiwfwjDC7gGPnXRIg8gOPrkQJPEwkMD9pKzFfuETs25fSy pp1qRow7sigsR67Prj/DZSAHfFXy5esoVS+FYCDjrlC1bZU3X51+j1CYYYa5rnjqPYTsKlPl9nR3X/HQpspPRgv3hbp9ApnuPEE=
X-CM-Analysis: v=2.4 cv=LrzAyWdc c=1 sm=1 tr=0 ts=6b2040ee a=TtGIKPysL77gqJQJ0e84vw==:117 a=TtGIKPysL77gqJQJ0e84vw==:17 a=IkcTkHD0fZMA:10 a=MKtGQD3n3ToA:10 a=1oJP67jkp3AA:10 a=pUM-KoujPXoA:10 a=jNMhuWE66HHA-8l89WsA:9 a=QEXdDO2ut3YA:10 a=QntwBIYgFbSgYk_f94M4:22 a=NWVoK91CQySWRX1oVYDe:22
Received: from getlinks.agency ([157.173.214.74])
	by smtp.hostinger.com with ESMTPSA
	id OG+LDu1AIGseCy4AWKK/+g:T2
	(envelope-from <adrian@getlinks.agency>)
	for <linux-bcachefs@vger.kernel.org>; Mon, 14 Dec 2026 19:18:06 +0000
Date: Tue, 15 Dec 2026 00:18:04 +0500
From: "adrian" <adrian@getlinks.agency>
To: <linux-bcachefs@vger.kernel.org>
Subject: Need brand mentions for your project?
Message-ID: <becb74e0d3a342edadee4b24@getlinks.agency>
X-Mailing-List: linux-bcachefs@vger.kernel.org
List-Id: <linux-bcachefs.vger.kernel.org>
List-Post: <mailto:linux-bcachefs@vger.kernel.org>
List-Help: <mailto:linux-bcachefs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bcachefs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bcachefs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bcachefs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

adrian here. We maintain relationships with editors across various industries for featured content placements.

With the right details about your focus area, we can share potential matches from our vetted network. Would you be open to sharing your core niche for tailored suggestions?

Talk soon,
adrian
