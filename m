Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798167170;
	b=ZZ0lUl58XB7lXzts40zG7IBGbhRFwDZM5OS7g3Xk+Xwa7ImLuXCEeHB+80SQZwk/qd+J
	 gvvth5TMhTeld3an5yEdR+o0N1n5X/J4a/WdSOhlJiqoBE+whO4pnEIPBmzQDbXtIQHPM
	 6GxM4XfZzCJGwjcyL0qeBUOe5WyE+9lvDftFPv6hbOCdwSj+A2SdM9EKPElpkX0oFGdB/
	 NbyniuROXKUVlD6F3HrdVqfGk5wQR4LuAEuXmw/yNXOAP1dCPtNPmALMcggOoNlxVX0Kh
	 3I489ThMv+cd80q4Ekbb84Om8uIZo95eqeHRMfofM9kfUBNF3Rs2HUafOu6PKJPhG0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798167170;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DmaDAbiHFci3BFhpCiYKkhjSMZWF/0h4ZRdDq9M+8go=;
	b=xAu/il6BZl6btWpk0qBj6WL+f44RvcZWTwL6xmrzOhGOdZDbPBSoQ5mY1Ur0nnfopvyX
	 sDx+GV2SANuIkgDAdsljW3YzVtChnO9lmDJMnr/VpDlTTNyhbeU09eupg/C8oEIHZhPHd
	 4mqYxmvkGYy7EDBn60YFRsDwirD1Uhn/CyxI8pkyoaC3BPZvefYutvHdOv13eRdxR79Pv
	 5pp9Kl4kZgnCsUg8YnfFWDMmvHmRIwvZSi71aOXbbaF40Cda8r8mboxZ8ze/qsdjIrbZO
	 xiugwZxopxtfMZFQjYCAz6pyI/ExxCCkjyXED4oO3rjKU0ZSeAFz0Oq6h+JLxp6iHoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="xuH2FnV/";
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B092606A31A
	for <linux-bcachefs@vger.kernel.org>; Fri, 25 Dec 2026 02:52:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B092606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xuH2FnV/
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso4578474eec.0
        for <linux-bcachefs@vger.kernel.org>; Thu, 24 Dec 2026 18:52:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798167169; x=1798771969; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DmaDAbiHFci3BFhpCiYKkhjSMZWF/0h4ZRdDq9M+8go=;
        b=xuH2FnV/0FAymaWt0UnX5K7+9fnOSsVNNO/Mo1BNqY2CI2mPCfgO3ISw1d03xI2Wyb
         S+uc/zsB20bZLNCYQICTH6QCChc09q3HR1abap1dxp9JJNkR7AMLW0lwqWfaGs+WutYN
         OZsMDn71lVU+O0kL5U52Vt3YuQAqn/urVehSy/2hKDh47LTsVbO+c6gtUtFvTRmUagDH
         TpZsl2WR87261OZUc2oGh4Extm329rrlS36HrOor4I6/BITWqVw5zhBNH3G9mbsVLetW
         MFoOmBbE5kS7rdke+iCK57+8H1QrYqtpcWcDzrlFzfHSDbCbJSCXxLw5upipxcGYGUU5
         2G/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798167169; x=1798771969;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DmaDAbiHFci3BFhpCiYKkhjSMZWF/0h4ZRdDq9M+8go=;
        b=zbAT3qvMMc5XzjcoHo/+3sICyNZB0xbIIsBsLy5rMRH/YlrgY3LLr3bikw3omcKYon
         OBQAs+0mW41l/Rcj2O5p0o8vK+Tp64GA2tgYu2rvTcst1Dcc+sovbo9wTcvZat36EHkg
         XTx2DASfwJt5XkAzynnNqcNtBGK+pjABNwFj3/MKrRf39lNCZF1sfzboDaWF4g2zthDE
         Bj5717Sf1dVcOgcUqnYBLk6QCj0wiy9zbR7YKvm+UMZWghNY56M610MVRY1IY8zuA5r0
         9vWqXtKdVulpJsss5giZqE6KMz6qKt9hitNQlpn50+xrfdbEUfLJ690kg3ue/VES8Ckw
         YDkQ==
X-Gm-Message-State: AB4q+uFgXsRKinWD2D9xZtldPwPZu871TqwEoxDgAh/srfniW4ZIg0wH
	Vdu/+v/agy+/nVXaaNKseY9IXSfY3zl9CuVofN8jRfeCpFoj8qjTbsvJ4VkIFLq3
X-Gm-Gg: AZFdTZdeF+17Bb4xHvIXfg0kNE0iyIyu4u4MHznImHMsJKmbmHkWUf40s0YSemEJwlJ
	IyczfckfCeF6z9Y4uQSjyZ6+tYy5BbcqkvKN9lwBu1pePPMrTqeaZBJfauQPwMllp/4eO5g9fVA
	3Ucml9sggqsrTX40OO845krh5ytanyvklHgZDM3KGeyhW/TeOODfkyQVrATB6Fd2f9WlDAhW33m
	690VUCnfI97uZMWGUBNS8Np8/U7uAtwU9KcTR2DzvE7q+2rOmaDEo9nJM9I5yTKkkKX6brMZQAk
	yuNVnODpW5wxwS+8NizDwJ+mqe/bN8NJl37nhsDBfCMKrBzLU2PNKubhYqvFL7x2PhjD5EE+UPo
	xOfsb4fr1ncDmjNxA9rHucy8bhBTGti6OFihOkK+261Hh76tFtPrL8gPz1Tf+2RMJm6tttzfg5a
	3meH/K99ZuNCDvLlW1FB1pBcqYqDJtBB8CcqqW0BgLRkfvvH+Fi48bAKVkGhtBEgwaQTBoTJdyJ
	u+D7zLIH1QRF0/07uFmHmMEguCZnW+XTOnvre2tEjpXumJ8wiv9HBdUn6XHDJkFquxCXKA0DXRb
	yKrRhX3zYldivyBQiEdAHCPSjnAhV/6wMDQ1IortO3xaYwJ9O+fgRmMstr8df0lfAJ72aTi4Vhw
	5KtFnRJfyKS8=
X-Received: by 2002:a05:7300:d709:b0:386:abe8:32b0 with SMTP id 5a478bee46e88-38b2785a2f5mr15328028eec.8.1798167169320;
        Thu, 24 Dec 2026 18:52:49 -0800 (PST)
Received: from localhost ([2401:4900:32b8:b455:2d47:a1f1:cdf4:5492])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d15cbd6dcsm15506384eec.5.2026.12.24.18.52.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 18:52:49 -0800 (PST)
From: HehBot <razor7827@gmail.com>
To: linux-bcachefs@vger.kernel.org
Cc: HehBot <razor7827@gmail.com>
Subject: [PATCH 1/2] cli: a shared --color[=WHEN] for log colors
Date: Fri, 25 Dec 2026 08:22:18 +0530
Message-ID: <20261225025219.113755-2-razor7827@gmail.com>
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

Replace --colorize <bool> on mount, list, and kvdb with --color[=WHEN] (auto/always/never). auto respects NO_COLOR, CLICOLOR_FORCE, and stderr tty. Legacy -c/--colorize <bool> still accepted as hidden flags.

Also fix list's help text: -f runs fsck, not -c.
---
 bcachefs.8                | 16 ++++++++++++----
 src/commands/generator.rs |  2 +-
 src/commands/kvdb.rs      | 17 ++++++++++++-----
 src/commands/list.rs      | 19 ++++++++++++-------
 src/commands/mount.rs     | 17 +++++++++++------
 src/logging.rs            | 36 ++++++++++++++++++++++++++++++++++--
 6 files changed, 82 insertions(+), 25 deletions(-)

diff --git a/bcachefs.8 b/bcachefs.8
index 85d9c87c5..2445ef03a 100644
--- a/bcachefs.8
+++ b/bcachefs.8
@@ -458,8 +458,12 @@ wait for password to become available before mounting.
 .It Cm ask
 prompt the user for password.
 .El
-.It Fl c , Fl -colorize Ns = Ns ( Cm true | false )
-Force color on/off. Default: auto-detect TTY
+.It Fl -color Ns Op = Ns Ar WHEN
+When to colorize log output: auto (default), always, or never.
+.Fl c Ar bool
+and
+.Fl -colorize Ar bool
+are accepted as deprecated equivalents.
 .It Fl n , Fl -no-mtab
 Do not update
 .Pa /etc/mtab .
@@ -803,8 +807,12 @@ End position
 .Cm keys)
 .It Fl f
 Check (fsck) the filesystem first
-.It Fl c , Fl -colorize Ns = Ns ( Cm true | false )
-Force color on/off. Default: auto-detect TTY
+.It Fl -color Ns Op = Ns Ar WHEN
+When to colorize log output: auto (default), always, or never.
+.Fl c Ar bool
+and
+.Fl -colorize Ar bool
+are accepted as deprecated equivalents.
 .It Fl v
 Verbose mode
 .El
diff --git a/src/commands/generator.rs b/src/commands/generator.rs
index a4932fbe4..6022f806f 100644
--- a/src/commands/generator.rs
+++ b/src/commands/generator.rs
@@ -317,7 +317,7 @@ fn write_dropin(normal_dir: &Path, e: &Entry) -> Result<()> {
 /// better outcome than one that doesn't mount at all.
 fn cmd_generator(argv: Vec<String>) -> Result<()> {
     // No colour: a generator's output goes to the journal, not a terminal.
-    logging::setup(0, false);
+    logging::setup(0, logging::ColorChoice::Never);
 
     let Some(normal_dir) = argv.get(1).map(PathBuf::from) else {
         warn!("generator: no output directory given");
diff --git a/src/commands/kvdb.rs b/src/commands/kvdb.rs
index ec08b0352..1661054e0 100644
--- a/src/commands/kvdb.rs
+++ b/src/commands/kvdb.rs
@@ -34,7 +34,7 @@
 //! rejected; whether we want a validation-bypass mode for injecting those is
 //! an open question.
 
-use std::io::{stdin, stdout, IsTerminal};
+use std::io::{stdin, IsTerminal};
 use std::ops::ControlFlow;
 use std::path::PathBuf;
 use std::sync::atomic::{AtomicBool, Ordering};
@@ -218,9 +218,15 @@ pub struct Cli {
     #[arg(short = 'c', long = "command")]
     commands: Vec<String>,
 
-    /// Force color on/off. Default: autodetect tty
-    #[arg(long, action = clap::ArgAction::Set, default_value_t=stdout().is_terminal())]
-    colorize: bool,
+    /// When to colorize output (default: auto)
+    #[arg(long, value_enum, value_name = "WHEN",
+        num_args = 0..=1, default_missing_value = "always",
+        require_equals = true)]
+    color: Option<logging::ColorChoice>,
+
+    /// Deprecated: use --color=WHEN
+    #[arg(long = "colorize", hide = true, value_name = "BOOL")]
+    colorize: Option<bool>,
 
     /// Verbose mode
     #[arg(short, long, action = clap::ArgAction::Count)]
@@ -1367,7 +1373,8 @@ fn run_line(repl: &mut Repl, line: &str) -> Result<ControlFlow<()>> {
 }
 
 fn kvdb(cli: Cli) -> Result<()> {
-    logging::setup(cli.verbose, cli.colorize);
+    let color = cli.color.or(cli.colorize.map(logging::ColorChoice::from)).unwrap_or_default();
+    logging::setup(cli.verbose, color);
 
     let mut fs_opts = OptsGiven::default();
     fs_opts.set_degraded(DegradedAction::very);
diff --git a/src/commands/list.rs b/src/commands/list.rs
index 1ea0adbc8..435ff2e7b 100644
--- a/src/commands/list.rs
+++ b/src/commands/list.rs
@@ -5,7 +5,6 @@ use bcachefs_kernel::opts::FsckErrOpt;
 use bcachefs_kernel::btree::{bkey::prelude::*, iter::{BtreeIter, BtreeIterFlags, BtreeNodeIter}};
 use bcachefs_kernel::fs::Fs;
 use clap::Parser;
-use std::io::{stdout, IsTerminal};
 
 use crate::commands::opts::preset;
 use crate::logging;
@@ -185,7 +184,7 @@ Modes: keys (default) prints key/value pairs, \
 formats shows btree node packing format, nodes shows btree node keys, \
 nodes-ondisk shows the raw on-disk representation.\n\n\
 Use -b to select a btree (default: extents), -s/-e for start/end \
-position, -l for btree depth, -k to filter by key type. With -c, \
+position, -l for btree depth, -k to filter by key type. With -f, \
 runs fsck before listing. Output is used for debugging filesystem \
 state, verifying btree contents, and inspecting on-disk layout.")]
 pub struct Cli {
@@ -216,10 +215,15 @@ pub struct Cli {
     #[arg(short, long)]
     fsck: bool,
 
-    // FIXME: would be nicer to have `--color[=WHEN]` like diff or ls?
-    /// Force color on/off. Default: autodetect tty
-    #[arg(short, long, action = clap::ArgAction::Set, default_value_t=stdout().is_terminal())]
-    colorize: bool,
+    /// When to colorize output (default: auto)
+    #[arg(long, value_enum, value_name = "WHEN",
+        num_args = 0..=1, default_missing_value = "always",
+        require_equals = true)]
+    color: Option<logging::ColorChoice>,
+
+    /// Deprecated: use --color=WHEN
+    #[arg(short = 'c', long = "colorize", hide = true, value_name = "BOOL")]
+    colorize: Option<bool>,
 
     /// Verbose mode
     #[arg(short, long, action = clap::ArgAction::Count)]
@@ -274,7 +278,8 @@ fn cmd_list_inner(opt: &Cli) -> anyhow::Result<()> {
 fn list(opt: Cli) -> Result<()> {
 
     // TODO: centralize this on the top level CLI
-    logging::setup(opt.verbose, opt.colorize);
+    let color = opt.color.or(opt.colorize.map(logging::ColorChoice::from)).unwrap_or_default();
+    logging::setup(opt.verbose, color);
 
     cmd_list_inner(&opt)
 }
diff --git a/src/commands/mount.rs b/src/commands/mount.rs
index e32f2ea6f..af6d6144a 100644
--- a/src/commands/mount.rs
+++ b/src/commands/mount.rs
@@ -1,7 +1,6 @@
 use std::{
     collections::HashSet,
     ffi::{CStr, CString, OsString},
-    io::{stdout, IsTerminal},
     os::fd::{AsFd, AsRawFd, OwnedFd},
     os::unix::ffi::OsStringExt,
     path::{Path, PathBuf},
@@ -834,10 +833,15 @@ pub struct Cli {
     #[arg(short = 't', long = "type", default_value = "")]
     fs_type: String,
 
-    // FIXME: would be nicer to have `--color[=WHEN]` like diff or ls?
-    /// Force color on/off. Autodetect tty is used to define default:
-    #[arg(short, long, action = clap::ArgAction::Set, default_value_t=stdout().is_terminal())]
-    colorize: bool,
+    /// When to colorize output (default: auto)
+    #[arg(long, value_enum, value_name = "WHEN",
+        num_args = 0..=1, default_missing_value = "always",
+        require_equals = true)]
+    color: Option<logging::ColorChoice>,
+
+    /// Deprecated: use --color=WHEN
+    #[arg(short = 'c', long = "colorize", hide = true, value_name = "BOOL")]
+    colorize: Option<bool>,
 
     /// Verbose mode
     #[arg(short, long, action = clap::ArgAction::Count)]
@@ -880,7 +884,8 @@ fn mount(cli: Cli) -> std::process::ExitCode {
     // TODO: centralize this on the top level CLI
     // First: the FUSE path below reports its failures with error!(), which
     // says nothing at all until this has run.
-    logging::setup(cli.verbose, cli.colorize);
+    let color = cli.color.or(cli.colorize.map(logging::ColorChoice::from)).unwrap_or_default();
+    logging::setup(cli.verbose, color);
 
     let (via_fuse, options) = take_fuse_option(&cli.options);
 
diff --git a/src/logging.rs b/src/logging.rs
index 943b7a6b7..ed7d7e48e 100644
--- a/src/logging.rs
+++ b/src/logging.rs
@@ -10,33 +10,65 @@
 //! Info and below are only reachable with -v, which is a developer or someone
 //! being talked through a problem, and there file:line is the whole point.
 
-use std::io::Write;
+use std::io::{IsTerminal, Write};
 
+use clap::ValueEnum;
 use env_logger::WriteStyle;
 use log::{Level, LevelFilter};
 use owo_colors::{OwoColorize, Style};
 
+// When to colorize log output.
+#[derive(Clone, Copy, Debug, Default, PartialEq, Eq, ValueEnum)]
+pub enum ColorChoice {
+    #[default]
+    Auto,
+    Always,
+    Never,
+}
+
+impl From<bool> for ColorChoice {
+    fn from(b: bool) -> Self {
+        if b {
+            ColorChoice::Always
+        } else {
+            ColorChoice::Never
+        }
+    }
+}
+
 /// How we were invoked, which at boot is `mount.bcachefs` rather than
 /// `bcachefs` - the more useful of the two to see in a journal.
 fn prog() -> String {
     std::env::args()
         .next()
         .and_then(|a| {
             std::path::Path::new(&a)
                 .file_name()
                 .map(|f| f.to_string_lossy().into_owned())
         })
         .unwrap_or_else(|| "bcachefs".to_string())
 }
 
-pub fn setup(verbose: u8, color: bool) {
+pub fn setup(verbose: u8, color: ColorChoice) {
     let level_filter = match verbose {
         0 => LevelFilter::Warn,
         1 => LevelFilter::Info,
         2 => LevelFilter::Debug,
         _ => LevelFilter::Trace,
     };
 
+    let color = match color {
+        ColorChoice::Always => true,
+        ColorChoice::Never => false,
+        ColorChoice::Auto => {
+            let no_color = std::env::var_os("NO_COLOR")
+                .is_some_and(|v| !v.is_empty());
+            let force = std::env::var_os("CLICOLOR_FORCE")
+                .is_some_and(|v| !v.is_empty() && v != "0");
+            !no_color && (force || std::io::stderr().is_terminal())
+        }
+    };
+
     let style = if color {
         WriteStyle::Always
     } else {
-- 
2.56.1

