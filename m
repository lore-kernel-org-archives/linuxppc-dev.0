Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24BBE606A327
	for <linuxppc-dev@archiver.kernel.org>; Mon, 14 Dec 2026 19:30:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YaljboiG
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jp9J13YD5z30DH;
	Tue, 15 Dec 2026 06:30:25 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a00:1450:4864:20::12b" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797276625;
	cv=pass; b=gHoRDCkKoFypWsk7JL5XpQv7Hu+ZKYCfrqdob8YCTbo596SeCW0m/ULSGVr/KvJdwMZiC5fFr+PWvGK1XiBWCfNQvbp/7LoZSlRcsEdepMOPtEttIvq+LZeWw4WqS705IkJ8gEddh7oq/ObL3H4vSkwnqtzZOUiOxDR4Kz/8jDJIM9L9AAdDcnv5wEfBhWO+pWDCJtdJrOgGGHVElGnULXzKUAtoqriVEOCtZyIp51c7r1DkOdYbla6N+/7n/eSa6SNJC/wW/mbfxpqeV1ITcJUawlvt3gzC5GIL3pqDg4jTRiMo+OEzT5IGJSJPa1BIYpJRlvpnuDDyQeaqv0ouEw==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797276625; c=relaxed/relaxed;
	bh=ZSOMELC6gHD26EsWp2TwxWADibUDx7ewiM2J6SHXS3c=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=kSAutGO8V8Zp0vxv6MD0tFbftu0YxITM5Iccxmc5aL18eqkzcvVx3yPj0kUgDdQ/U0OsmEaYFHyFZ5/0HNva68uQJwpJnpnGKYyYlDLfw3mWGMk7khSO/wg4wTDW0JIO4jojYz843ZItybOe42fKhbQIlpSQpMBNCtLZIxyJdiixwMMA4+74VnqKaD81vbIszGUN0S0McvG0c2pnhd89QdB2DekbElqc0CunhiI+diEabhj3HUzBZGqHatw7QgCeM79Umc8BPeCq5MUR3P20dngGWqXhXCbNYSAtTk58qthJHDbC2DW6XPkn03IBMwzhHhs80FTquxqSe7nxy+Fiaw==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YaljboiG; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::12b; helo=mail-lf1-x12b.google.com; envelope-from=mattst88@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YaljboiG;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::12b; helo=mail-lf1-x12b.google.com; envelope-from=mattst88@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-lf1-x12b.google.com (mail-lf1-x12b.google.com [IPv6:2a00:1450:4864:20::12b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jp9Hz50M1z2yMK
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 06:30:23 +1100 (AEDT)
Received: by mail-lf1-x12b.google.com with SMTP id 2adb3069b0e04-5c3a5476ed9so3070442e87.1
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 14 Dec 2026 11:30:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797276618; cv=none;
        d=google.com; s=arc-20260327;
        b=isLCs65YekV9BzgbNzOeA7B5RK1mbJWKbZ/qqyQGbCDtBw7mtIUE6Aj6DFH2yXDiZH
         ZYWjn3dc2hzcuqNBnGKMie7BKw6qjLrjag5ctp1axSMCm9utXEuoZgzlfsC3pwHgBsQ1
         af6SUWIt1FfMubUJS8JooeZkMAqzynNQMbZTqkSmsTO4dQ21kOD7pAwve15OWKzdBNWd
         SURXqdoo0+NyOOk1vKGiLcHJTkQ7DQSDbLvtYEHGQaWMO8M8z027ujpmEeQUEKJ8uMN+
         vraR9FHonGCOna6xHrWBBhR9/m/OZcNLmi+TG2lrO7yPWCGeqlqKPJvDZGkl8DpqYBDl
         C4IA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ZSOMELC6gHD26EsWp2TwxWADibUDx7ewiM2J6SHXS3c=;
        fh=JiS51jGU40FLBEtUtFNXrN0jwDvKJSY+YOZw9nacfsU=;
        b=jdxabiElj8+jHkcLAeHXeAHwfpWS2XNYoxlrEjAKFxtzOQMxFDuJUqG2kEAOkJcKmU
         vKVPsW7jND3JBRlm90e0IhmwL/yoIH8zOJc4deYCjsPjOzPD5xEnV7Js9NIou/ML2Aqt
         sDm/cubdyBo0h2yd+u5QNj8MELFsGGg+r3whw3JO3TRgs14Td9sAM2QcBN9wmzRT9w6r
         ww2zmKgg6UwCQHhkmA8iadP7t5UX6ziA+RsOku4WELsRSq2tHP9BdsCXrJTwPHLRqV/u
         Ub9GTMkL5yR+SyoG4o+MNMENznmM8FuY8paEU/xSk00pOOcnCRse26ZWiToMiwBl5e/z
         lLYw==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797276618; x=1797881418; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZSOMELC6gHD26EsWp2TwxWADibUDx7ewiM2J6SHXS3c=;
        b=YaljboiGbR0xNuYSbnt7t5iB55O0Gt05mO0enPzSqmLNL5cZWuAbUuNN1gXBks9O4d
         ACoEnH0sbomz1oQh2yYIl4qzvV0ria7g7M8mbtbqXG0ts2SlfYGcXYOZDUKKxlkTUxo6
         t0jbgPJD4xXAdD4jwMjVg1hVx6W/VSZeJvKsiAibqqSGTy8DH3I0nnUkolkowRvDBU8W
         SHPlgXeEUd99pPs+xZiDlFQCRfXMi3qXWF7oPmQ3YHjNmBtO68cb2y313GzNSZMbEZ6Y
         PVhcpVB4rwgBb/5x2e/Qn7WLec3klK4wWFoZ0w1m9bpjyeu3foLlENREDlAJAbwtURQB
         0rWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797276618; x=1797881418;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZSOMELC6gHD26EsWp2TwxWADibUDx7ewiM2J6SHXS3c=;
        b=k7NRIYDAoYjbrNd9mhyCHZirEMxgdPAp8puVhoXxXcKd1pXnHBsxUkalvkxon76jOa
         c+MMnSkgcgOrjp0Av7MpqOEGLuqSSoNhC1A5OWPTyB6fe1bn3JZLQvGJ93rA2AVv2mMg
         jF36cl5BkDTm7T+rMtNI8h6q2uJEmSr51PVzTkJUNT8DxFkQY3CMsZpkuw2bS6ojRwaV
         0QOul/jKjuBt/2ZkDPH/mZJFuub1z3Xns2by+E04TmLk+a58vmBpfHZo7ndkvhsEwgGB
         m6gEiUZJuKDhKdHZntL0aYvZemjFHS8Bv0+sjurifMwU1f6XWx4vQVW3LoAevMycIUBH
         P3sQ==
X-Forwarded-Encrypted: i=1; AL+hErGtbAju0kmSk8Gcu8q4S7RpZaC0f9FytU+W+GYTRi8LQ0UlIxS+4cGBIo3KvMLl69lxVr64QO4FRv8eG5M=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uF/RffM8Oai9QTK3vrHr9w6DD/fpT8kzwKXTEiz7RVJymsh5aFJ
	cpbEv22qSSO4olLbBEKfmQ+QhOfEbbFg1ZwW2a/bMJywFgprcbkCD4CgoL9oSYtFsWgC7mnQIKR
	3uPqvi53Q3K8W9C9sMgSDzv0eCIKDQRE=
X-Gm-Gg: AZFdTZc+fEywnOl5264y/sgvz7pFFbtAUlFhJAdELYwu32lVetP+R83w1vy1LcRQv9T
	tD9/1absAyRGzMShqHtApBMZTZpyGTmVAtzf3KdMdHfuAdsixEIScLJ+unPMnbjjqTlamXIUddu
	AulxxSWrwxT3XzKp6oByEC03/aexeXMh+0UDP/nnBKX+aeX5xtoTa7IoEMOFAqVE9HRLZKz0H3p
	tm7SfZec5x/qb9CSuc+xyGiMAtKt0Ke4RL7Uw4ArRredf98wfMOLWND6leygzbZJbYrWnmBrGK7
	lFKiZum3SzQnqVE2ViQ2v6UQrYQdiT/mRzWAc7uDC8ek8TeB2Aa7eeabEjSeMdyVHPhiw6N8fzW
	kY7RNO9+oMcoztEoHvQ3phtzOiapeQIIdLxQDaoJiwcT4PAYkoVK9K8jsxQPMBKLtRtXFfaK4L2
	FsnyfUsXo9X/JTJ5QTwBfvQ5d+7xvLjKtukyGBRRvN7dmE+/0=
X-Received: by 2002:a05:6512:2381:b0:5c3:b245:7ac9 with SMTP id
 2adb3069b0e04-5c518360670mr1845360e87.3.1797276617938; Mon, 14 Dec 2026
 11:30:17 -0800 (PST)
X-Mailing-List: linuxppc-dev@lists.ozlabs.org
List-Id: <linuxppc-dev.lists.ozlabs.org>
List-Help: <mailto:linuxppc-dev+help@lists.ozlabs.org>
List-Owner: <mailto:linuxppc-dev+owner@lists.ozlabs.org>
List-Post: <mailto:linuxppc-dev@lists.ozlabs.org>
List-Archive: <https://lore.kernel.org/linuxppc-dev/>,
  <https://lists.ozlabs.org/pipermail/linuxppc-dev/>
List-Subscribe: <mailto:linuxppc-dev+subscribe@lists.ozlabs.org>,
  <mailto:linuxppc-dev+subscribe-digest@lists.ozlabs.org>,
  <mailto:linuxppc-dev+subscribe-nomail@lists.ozlabs.org>
Precedence: list
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214104354.200832-1-sshegde@linux.ibm.com>
In-Reply-To: <20261214104354.200832-1-sshegde@linux.ibm.com>
From: Matt Turner <mattst88@gmail.com>
Date: Mon, 14 Dec 2026 14:30:05 -0500
X-Gm-Features: Aa3M54pSQYVfMIGJVYW5Vc99s8Qnfyd_QGX3Se7AGqgypQGVozOIUnT1M8Q45c0
Message-ID: <CAEdQ38H8Uup076EdfXWiwi_KzSVFgwcQWpKUvjNZpn3G=F0OuA@mail.gmail.com>
Subject: Re: [PATCH v4 0/9] cacheinfo, powerpc, sched: Move powerpc to generic cacheinfo
To: Shrikanth Hegde <sshegde@linux.ibm.com>
Cc: maddy@linux.ibm.com, linuxppc-dev@lists.ozlabs.org, 
	linux-kernel@vger.kernel.org, gregkh@linuxfoundation.org, rafael@kernel.org, 
	dakr@kernel.org, johan@kernel.org, driver-core@lists.linux.dev, 
	mingo@kernel.org, peterz@infradead.org, tglx@kernel.org, 
	sudeep.holla@kernel.org, christophe.leroy@csgroup.eu, kprateek.nayak@amd.com, 
	srikar@linux.ibm.com, tim.c.chen@linux.intel.com, yu.c.chen@intel.com, 
	ritesh.list@gmail.com, jhladky@redhat.com, blum@kernel.org, 
	venkat88@linux.ibm.com, samir@linux.ibm.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 5:44=E2=80=AFAM Shrikanth Hegde <sshegde@linux.ibm.=
com> wrote:
> Please test this series on other PowerPC platforms, particularly those
> with different device-tree cache descriptions.

Tested on an iMac G4 (PowerMac6,1, 7448, ppc32, CONFIG_SMP=3Dn) on top
of v7.4-rc6.

Open Firmware on this machine describes only the L1 caches, as
d-cache-* and i-cache-* properties on the cpu node. There is no
l2-cache node, so the unified and split L2 paths (patches 2 and 4) are
not exercised here.

/sys/devices/system/cpu/cpu0/cache/index{0,1} report the same values as
before (Data and Instruction, 16K, 4-way, 128 sets, 32-byte lines), and
lscpu -C output is unchanged. No cacheinfo errors or warnings in dmesg.
The only new file is uevent.

There is no id file, though. cache_of_set_id() never finds a match for
a leaf whose fw_token is the cpu node itself, because
match_cache_node() starts walking from the next level. So "additionally
exposes id" in the cover letter is true for L2 and up, and for L1 on
big-core systems through cacheinfo_get_arch_id(), but not for L1 in
general.

Tested-by: Matt Turner <mattst88@gmail.com>

