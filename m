Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798167168;
	b=KsxUIfFs2+rZZ9rsb86Hx76wSy8+a+lqZ7I170ug8kSDzGbmiAzNNrbjQPlPEmgomTXV
	 loLtp7ZXyYpqdJZX1Yj6I75FKlfEmBRSJ1Cpe3Xqccky1BCKAv8irAuF+uo8SfLEBi0ij
	 f80NfBltVxTZ/TElW4hL0ojP0JxfmmtLylJLEWNzHSEzo4aZbCL6kAx180IGOGG1o6v6o
	 GvyCg6Gg9U7EX6+2QbD24xWKhVT1tioK771CAwsHzf5u33MqhtRFB0K0fyhWwrTp9KlFV
	 ojxFDp+t7xH4nLckFXatiH336esebc98nAlWFANiQMtG42YXaFgZpd9nHrhL4j71o1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798167168;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=bBhPZZ70FN3XVzD4/plsYulgXr5KClh/QOnr23R+oOo=;
	b=JBoZF2k6XvEHPFzJq7KQOHB9JRjsBreLp6XPT69Wseey0fWR23GE1XJMsDHh+QIVG8VF
	 0TniJV12FLi9qjN9S+l3i0ewJ2cgev8B9xUBT2lgQ8NmVPP57tu1kokrHs3dcjdxBmQC+
	 1HruhLRQfExTFDXyeaHwX/gK0Kb17XltLnsLrqeQxPALOzgZmYKHjsxtDV2tZWcvW2N6n
	 bC06hRT7xv4+sbTEpU4L4jhuYkN67i6wSZcS7xiLQmR9V4zq8zwiPrUOaBOFHUz+Tf0zO
	 ZEE8IJX/+HX+HVjkimvez7uf8RBUCePb/SvkT/r1XwrJ0QBABN8wqS4CDJdl90WT71w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zXTSLG2o;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D715E606A31A
	for <linux-bcachefs@vger.kernel.org>; Fri, 25 Dec 2026 02:52:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D715E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zXTSLG2o
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38ab58f2d41so7469147eec.0
        for <linux-bcachefs@vger.kernel.org>; Thu, 24 Dec 2026 18:52:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798167167; x=1798771967; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bBhPZZ70FN3XVzD4/plsYulgXr5KClh/QOnr23R+oOo=;
        b=zXTSLG2ou8nb445Izjm6xnaAMlaWu7VnCV+0+nN98eNcH6yR/e5w97sqdtcN30UG35
         wSvQ0A6J+WXGUYnksAN7gtj3whSOZiOsoUUq/GPSGdRDZnyDQPfLjM79WColC+v1WrI/
         I6bDl+3BVwfMxTjcb6RGTAigwblphyxLbnr+kVNBZgyK6pmPxq/JwPOcGRd7HwkpWXsF
         UWJYClINWlyAKdX+yBKE/ayLo3PLfB6ZMG6q1CpcLBFbG81IzE6aa4C1NDqMA2CVzwYS
         E38Gg/OxkN+1p5BLV8XCmYRm4dbp2yo9lB9NRLKuz5YHn0Ib9TWRecEEoyFSFFCOT1ud
         o2HA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798167167; x=1798771967;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bBhPZZ70FN3XVzD4/plsYulgXr5KClh/QOnr23R+oOo=;
        b=pLp7zjy6pFhpvT8NfCL6YL/6zBxNhddI/fQg/oNw6jRz3a+AfDxK3TYsQV/uKxmtpL
         EAKjLzasMbcJoxux5v2ZJ1FEwjMXOh+DNEN9DBgkEwpdgAZEEqdIZhebHfR1RPaBw6eU
         sUnDcuJF1Y7nDni/nMNxJRWr0DtUEeweV+ntj60iLXvMm56YhfeseFTnP/QfDf28AYxT
         h9FHCTZJv+MHFsrUMt+1HX2LhS7VfigRLV3CrsWzIQVhw6xA/WDDsyGbcmexyREL8mcb
         YnMMJ9tauNbTx6dJwWkcbMj26vavsesUzaQ5rpYbyUy4WDp1TPdFcdO0T5eU3Oaiy0Nv
         wGfw==
X-Gm-Message-State: AB4q+uEY1t6zI6ObX17b6W4FyKlO0UlpRDm7W9ZvhmyOU/tXeNdlK2gu
	GBLF63+OQpXByp9OzxMvgIVrmn2KAS4xcEglIStajaRNFKnhl4UMvWkkJE680mKI
X-Gm-Gg: AZFdTZevKUAM1GAsImGnK3rmeM6fROXdxOdSGaxeMQ34zMjZSfZ2sAEm0fNPYYZ1hsZ
	WNuA2TyRFem6E8Bwpj6RzacSigAqYnyYqnUAoTVrqpn5169DOXK/3BpA676uA4liT1reXxhHQkZ
	U/YPRBfOesdX8oF5tAr+aufnDPwDj4QImjC6/sQRKaRCc0NqUtVeIaD55+VPLFmxJ2NtCfVgmHe
	v/6G5oedgnQEG77r6A84HnDaPQXtTrG5OLM9f6l/jqIbLFV8xQpEFqAMHRG40x9qr5dAxHzGd6v
	MueBXiU3ZWlutcWT628GSMCVf4+1LNapza98sD3Lp1puGtEcWSiyQ++6PG8uXJpv6or/AhmqDED
	XGdyRKz3Ahu/spKt+hMqCN0QWCb3ufIIsL45afksAgx5q+Yo4fME1OhavJFQOZgsWcYdinuYyW7
	p0EywyJe7euVFnrALoytU4ZloYsnrUTkquoQiV0OpOcn8OgebiEvzmYUEoSm8WLldKz3cPU3NtQ
	L4E0m1bnpg5/zzlCFYj2ZIeSqWLeSJpFWlIJwbMQXrRhxuk5xzMU4j+Jp0IDv7xKevHJUsgiXLy
	V0RYQND5ZHj+xV7f0+LxRu5HkQpLNODYnjgMm060Ba6LWZT+EtGxOAtCAhWFFW4xB3fVjFslbRz
	GW54HhMb9uQ==
X-Received: by 2002:a05:7300:fd13:b0:382:c1cf:163b with SMTP id 5a478bee46e88-38b27a91a5cmr16358219eec.32.1798167166873;
        Thu, 24 Dec 2026 18:52:46 -0800 (PST)
Received: from localhost ([2401:4900:32b8:b455:2d47:a1f1:cdf4:5492])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d15cbd6dcsm15506384eec.5.2026.12.24.18.52.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 18:52:46 -0800 (PST)
From: HehBot <razor7827@gmail.com>
To: linux-bcachefs@vger.kernel.org
Cc: HehBot <razor7827@gmail.com>
Subject: [PATCH 0/2] cli: --color[=WHEN] and kebab-case long flags
Date: Fri, 25 Dec 2026 08:22:17 +0530
Message-ID: <20261225025219.113755-1-razor7827@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-bcachefs@vger.kernel.org
List-Id: <linux-bcachefs.vger.kernel.org>
List-Post: <mailto:linux-bcachefs@vger.kernel.org>
List-Help: <mailto:linux-bcachefs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bcachefs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bcachefs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bcachefs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Replace --colorize <bool> on mount, list, and kvdb with --color[=WHEN]
(auto/always/never). auto respects NO_COLOR, CLICOLOR_FORCE, and stderr tty.
Legacy -c/--colorize <bool> still work as hidden flags.

Also switch long flags with underscores to hyphens, keeping the old spellings
as hidden aliases, fix a list help typo, and update bcachefs.8.

PR: https://github.com/koverstreet/bcachefs-tools/pull/1309

Tested: cargo build, cargo test, manual CLI/color checks.

HehBot (2):
  cli: a shared --color[=WHEN] for log colors
  cli: kebab-case long flags, old spellings as aliases

 bcachefs.8                    | 22 +++++++++++++--------
 src/commands/fsck.rs          |  2 +-
 src/commands/generator.rs     |  2 +-
 src/commands/kvdb.rs          | 17 ++++++++++++-----
 src/commands/list.rs          | 19 +++++++++++-------
 src/commands/mount.rs         | 21 ++++++++++++--------
 src/commands/recover_super.rs |  8 ++++----
 src/logging.rs                | 36 +++++++++++++++++++++++++++++++++--
 8 files changed, 91 insertions(+), 36 deletions(-)

-- 
2.56.1

