Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798167173;
	b=S1DgOGVOCsFh2/q2i9k9t/PboDxkjotUpRt9DWdKCw7pvqa8ELqH+KU+oEtYT7SNWYkW
	 DTLZyHdstXMQPUTwGgC8otyDERhav61DSwDC0TATt7bObK7cZyXQjk05GdAch9RHWqY1F
	 v04ULnDASD/dDNavkhTa+Mgg5hOhuHnhyvwm0iCU/TblW+KpPc7xaNCwELQI23y9akBJ9
	 uDvnfFcbswQQmb6UOiWwHEMUhbVeDCDjRaiibhfXjjN3/WGeWbnCaK2MRS+l8IRAvJJ9X
	 be+D/Ck8a+AQ2w9tXdXvIQ6ZsbgmZdV5/HuLH1N6sx5zFM5EBKzCUcOwlLInkXKaSeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798167173;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=t+XPu6iSqy2e4l5Ou3/h65N9dg8JcfbZHzIy3dHY/0I=;
	b=SkEBeCAkaEm2hg+kXb4mLq73GVjR9JHsGAPQF2rtMayRrkDdIcqB5raATeBnPsNUCeLy
	 HqyPgD/2hLRM2AbwJWeUlyiKQNQD01E4TIE/6UkRmir4Uq4hRE36Wv1VoCMwEuSNS1Mj5
	 tvY2Nvia6OqH9+H2rtQOB1DVeaE3tUELzvc22J4ScFXoSTzj/BeUmGQ3JtcfDCooY8QNb
	 D5K25z/9/pDyF/rI8nXTjOp4xj4WfElK7sIfJSN7IfC92pNtKSqGxXIDUQ/trlt4pCh2m
	 FSJAcyj8GNnXu+qhWi/PyM8/IJeUtBAzjEaJMEdbUbx0QWUFrD2tcfZFzn0fi+OVjSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dqMrvrOL;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2E65606A31A
	for <linux-bcachefs@vger.kernel.org>; Fri, 25 Dec 2026 02:52:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2E65606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dqMrvrOL
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38abd922fc3so5042054eec.0
        for <linux-bcachefs@vger.kernel.org>; Thu, 24 Dec 2026 18:52:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798167172; x=1798771972; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t+XPu6iSqy2e4l5Ou3/h65N9dg8JcfbZHzIy3dHY/0I=;
        b=dqMrvrOL6PRwKRHIKrfY94I1GYWryq/b+AOQwAvN5xolYKmBBnCHv3E0zGTVGTG3VW
         tgET37KloLSs3Oh4abV6IWsTodPk4gQ2W3Fw613MUl1+X8jkLXdNR2WrodUpmiPqFxiw
         ntPZJnrLjH0j6xiBrRvONgCfLNn7phzbzfpAPWO2MR20eF+1QZ/0mCEfIbg0vVoKtVmd
         bGN0pViSeHcvocl4+XEXkQI+DUtrJj5ik+9rQjm92V9CNdgra9355egvO1i09oyEyLdu
         4e0xbT+j8WE1uDz4yXChEjD0Y1XQX6Ysp4VtqpstGg1PckhNglmkEKZ7T+jbHg3oV5P8
         2Kmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798167172; x=1798771972;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=t+XPu6iSqy2e4l5Ou3/h65N9dg8JcfbZHzIy3dHY/0I=;
        b=tcF8as0orjpHtmWS/X2rbjZb6O1SNpk0eCNOQP+/GrEw2oBFtBvtOFwsJiN1M4tI0d
         faZtYuuQTg96EG67ijh7KxUe/4xnhGo5eWgI2zutZYPYEwmsjtydoNkNSW2I8BzBGXxM
         vKmD6tRxyCgRAmL74clNd5FyMsrk5ZIWfn3vJyrVsMeTfHZ8Vqb9Hl1hgQarP8la/49g
         XYNY4pkaLWv+VLDM01pX38qeVCuvDO0ftzO/Q4hkbV4GpbciPbb8pW33FNXQy6rrCfOK
         c6Z7UiUs+XnuBtYDn5vkVkQ6FvCe7MCNngY/QZmANVP2XkZbXoioc6+d3fU8AG/1h7f9
         YW2A==
X-Gm-Message-State: AB4q+uEpdC8s9rcghErIxI8W6BAWYatdhsyVwAZr9Dv3ei2ja8f7m+ba
	mz/0yF1IcRdAWM1f08qlyTLPVuvMp1z1R6q5XQzMG0OLb8pHGH0hX7/teTbLnm5W
X-Gm-Gg: AZFdTZedNXLCztaIxZ2rfZfXd+11iTckSm3c2qs9iqe31/4h6Rh+f/lBIuK3753WJM9
	/iHwtM1VYzoKcPTLwiw794muBdaccNcFXLiCisedmu/TATJbq2LEYBxnZL4V/Vy05pJxWaDVOYS
	DjbPx89bADl7N7z1Q9JhSk5BOBekRFzLrPhqDaGw5PQIAF5TcLraPZhO3JJ/lKxyGxXN+rM4SQZ
	dyyulETf5a9/RGoR+Fu67hjtuaRLcCb8I/iXksTTtZKC1vaHgVvgPZp6Pq5TlozaHopisY6b8pF
	uPOFU3kJjkd351Y3caUzUmknZvkbvpkIhBbfIWK5nGVbsiApz7nmAdUsUiPRaFlylxBb5QEVpSN
	HSA6GUPyM9/m6glQ9PGyChpPR75dEwchepi7KCr00DMiBnvRPE6Mxb/Pwkn8Rk7fib4BAZnH6Cw
	J5IPaJQES+kf9rQBSnkA4HaA5WYPX7Y8eAluRZ3gOiZx1PWIIn+v90Fg+mTz4Zvq52qRHJQeke4
	4cifSAb3S3N+Pn17bC9OES8PusqVKGmwaP18+NCbHSUPrezAm+mDh6Xt5DqhfMbO+GfBbwZkBBX
	KNwCeteHEELLnjbP4lTqlA2cPCD9HVgBCk/ud60/MVQoCDZJMieYikXtc/1F9cKsE8vgL5jspWF
	c306kVJLDiA==
X-Received: by 2002:a05:7300:6da4:b0:386:d0f0:5f75 with SMTP id 5a478bee46e88-38b2783baf8mr13633198eec.6.1798167171976;
        Thu, 24 Dec 2026 18:52:51 -0800 (PST)
Received: from localhost ([2401:4900:32b8:b455:2d47:a1f1:cdf4:5492])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d15cbd6dcsm15506384eec.5.2026.12.24.18.52.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 18:52:51 -0800 (PST)
From: HehBot <razor7827@gmail.com>
To: linux-bcachefs@vger.kernel.org
Cc: HehBot <razor7827@gmail.com>
Subject: [PATCH 2/2] cli: kebab-case long flags, old spellings as aliases
Date: Fri, 25 Dec 2026 08:22:19 +0530
Message-ID: <20261225025219.113755-3-razor7827@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261225025219.113755-1-razor7827@gmail.com>
References: <20261225025219.113755-1-razor7827@gmail.com>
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

Rename --ratelimit_errors, --dev_size, --scan_len, --src_device, --dev_idx, and --key_location to kebab-case, keeping old spellings as hidden aliases.

Update bcachefs.8, and fix stale reconstruct_alloc entries: --reconstruct_alloc is actually --dangerously_reconstruct_alloc, and fsck has no -R flag.
---
 bcachefs.8                    | 6 ++----
 src/commands/fsck.rs          | 2 +-
 src/commands/mount.rs         | 4 ++--
 src/commands/recover_super.rs | 8 ++++----
 4 files changed, 9 insertions(+), 11 deletions(-)

diff --git a/bcachefs.8 b/bcachefs.8
index 2445ef03a..af62bdebe 100644
--- a/bcachefs.8
+++ b/bcachefs.8
@@ -364,7 +364,7 @@ Don't open device in exclusive mode
 Use O_DIRECT (userspace only)
 .It Fl -sb Ns = Ns Ar offset
 Sector offset of superblock
-.It Fl -reconstruct_alloc
+.It Fl -dangerously_reconstruct_alloc
 Reconstruct alloc btree
 .It Fl -version_upgrade Ns = Ns ( Cm compatible | incompatible | none )
 Set superblock to latest version, allowing any new features
@@ -498,10 +498,8 @@ Don't repair, only check for errors
 Assume "yes" to all questions
 .It Fl f
 Force checking even if filesystem is marked clean
-.It Fl r , Fl -ratelimit_errors
+.It Fl r , Fl -ratelimit-errors
 Don't display more than 10 errors of a given type
-.It Fl R , Fl -reconstruct_alloc
-Reconstruct the alloc btree
 .It Fl v
 Be verbose
 .El
diff --git a/src/commands/fsck.rs b/src/commands/fsck.rs
index 1068638d3..86cc3cee0 100644
--- a/src/commands/fsck.rs
+++ b/src/commands/fsck.rs
@@ -46,7 +46,7 @@ pub struct FsckCli {
     opts: Vec<String>,
 
     /// Don't display more than 10 errors of a given type
-    #[arg(short = 'r', long = "ratelimit_errors")]
+    #[arg(short = 'r', long = "ratelimit-errors", alias = "ratelimit_errors")]
     ratelimit_errors: bool,
 
     /// Use the in-kernel fsck implementation
diff --git a/src/commands/mount.rs b/src/commands/mount.rs
index af6d6144a..383f8e98b 100644
--- a/src/commands/mount.rs
+++ b/src/commands/mount.rs
@@ -793,16 +793,16 @@ pub struct Cli {
     /// Path to passphrase file
     ///
     /// This can be used to optionally specify a file to read the passphrase
-    /// from. An explictly specified key_location/unlock_policy overrides this
+    /// from. An explicitly specified --key-location overrides this
     /// argument.
     #[arg(long)]
     passphrase_file: Option<PathBuf>,
 
     /// Passphrase policy to use in case of an encrypted filesystem. If not
     /// specified, the password will be searched for in the keyring. If not
     /// found, the password will be prompted or read from stdin, depending on
     /// whether the stdin is connected to a terminal or not.
-    #[arg(short = 'k', long = "key_location", value_enum)]
+    #[arg(short = 'k', long = "key-location", alias = "key_location", value_enum)]
     unlock_policy: Option<UnlockPolicy>,
 
     /// Device, UUID=\<UUID\>, OLD_BLKID_UUID=\<UUID\> (fstab), or LABEL=\<label\>
diff --git a/src/commands/recover_super.rs b/src/commands/recover_super.rs
index 599ac5d49..adc9f144a 100644
--- a/src/commands/recover_super.rs
+++ b/src/commands/recover_super.rs
@@ -22,23 +22,23 @@ use crate::commands::format_util::{self, SUPERBLOCK_SIZE_DEFAULT};
 #[command(about = "Attempt to recover overwritten superblock from backups")]
 pub struct RecoverSuperCli {
     /// Size of filesystem on device, in bytes
-    #[arg(short = 'd', long = "dev_size")]
+    #[arg(short = 'd', long = "dev-size", alias = "dev_size")]
     dev_size: Option<String>,
 
     /// Offset to probe, in bytes (must be a multiple of 512)
     #[arg(short = 'o', long = "offset")]
     offset: Option<String>,
 
     /// Length in bytes to scan from start and end of device
-    #[arg(short = 'l', long = "scan_len")]
+    #[arg(short = 'l', long = "scan-len", alias = "scan_len")]
     scan_len: Option<String>,
 
     /// Member device to recover from, in a multi-device fs
-    #[arg(short = 's', long = "src_device")]
+    #[arg(short = 's', long = "src-device", alias = "src_device")]
     src_device: Option<String>,
 
     /// Index of this device, if recovering from another device
-    #[arg(short = 'i', long = "dev_idx")]
+    #[arg(short = 'i', long = "dev-idx", alias = "dev_idx")]
     dev_idx: Option<i32>,
 
     /// Recover without prompting
-- 
2.56.1

